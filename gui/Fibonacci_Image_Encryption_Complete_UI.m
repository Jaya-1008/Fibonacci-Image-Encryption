function Fibonacci_Image_Encryption_UI()
%FIBONACCI_IMAGE_ENCRYPTION_UI  Demonstration GUI for
%   "Fibonacci Neural Network Based Image Encryption Using Six-Dimensional
%    Chaotic Permutation and Fibonacci Q-Matrix Diffusion"
%
%   Requires (same folder or on the MATLAB path):
%       Encrypt.m, Decrypt.m, fibonacci_nn_qindex.m   (your files, unchanged)
%   Optional images (same folder): lena_gray.png, baboon.png, peppers.png
%
%   Interfaces used (exactly as in your code):
%       [I_enc, SS] = Encrypt(I, rounds, n, seed)
%       I_dec       = Decrypt(I_enc, SS, n)
%   Cropping of padded images is done here with SS{1}.originalSize.
%
%   "Recorded" = values transcribed from your experiment logs.
%   "Live"     = values calculated now by this application.
%
%   Needs MATLAB R2018b or newer (uifigure, uigridlayout, uiaxes).
%   Core MATLAB only; no toolbox is required (ode45 is core MATLAB).

if verLessThan('matlab','9.5')
    error('Fibonacci_UI:version', ...
        'This application needs MATLAB R2018b or newer (uigridlayout).');
end
checkDependencies();

REC = getRecordedResults();
appDir = fileparts(mfilename('fullpath'));
if isempty(appDir), appDir = pwd; end

navy  = [0.09 0.20 0.38];
cRec  = [0.00 0.45 0.74];
cLive = [0.85 0.33 0.10];
imgChoices = {'Loaded image (Tab 2)','Lena','Baboon','Peppers'};

%% ------------------------------------------------------------------
%  Shared application state
%  ------------------------------------------------------------------
st = struct();
st.img = [];  st.imgName = '';
st.enc = [];  st.SS = [];  st.dec = [];
st.encTime = NaN;  st.decTime = NaN;  st.encParams = [NaN NaN NaN];
st.mse = NaN;  st.psnr = NaN;
st.live.perf = {};  st.live.hist = {};  st.live.diff = {};
st.live.q = {};     st.live.key = {};
st.diffLive = [];
st.qLive = struct('name',{},'rounds',{},'seed',{},'n',{},'mse',{}, ...
                  'ent',{},'h',{},'v',{},'time',{});

%% ------------------------------------------------------------------
%  Main window
%  ------------------------------------------------------------------
fig = uifigure('Name','Fibonacci Neural Network Image Encryption', ...
    'Position',[30 30 1420 830],'Color',[0.95 0.96 0.98]);
mainGrid = uigridlayout(fig,[1 1]);
mainGrid.Padding = [4 4 4 4];
tg = uitabgroup(mainGrid);
place(tg,1,1);
tab1 = uitab(tg,'Title','1. Overview');
tab2 = uitab(tg,'Title','2. Encrypt / Decrypt');
tab3 = uitab(tg,'Title','3. Histogram & Entropy');
tab4 = uitab(tg,'Title','4. Differential (NPCR/UACI)');
tab5 = uitab(tg,'Title','5. Q-Power Analysis');
tab6 = uitab(tg,'Title','6. Key Sensitivity');
tab7 = uitab(tg,'Title','7. Consolidated Results');
tg.SelectionChangedFcn = @(~,~) onTabChanged();

%% ==================================================================
%  TAB 1 : OVERVIEW
%  ==================================================================
g1 = uigridlayout(tab1,[4 1]);
g1.RowHeight = {80,125,'1x',120};
lblTitle = mkLabel(g1,['Fibonacci Neural Network Based Image Encryption Using ' ...
    'Six-Dimensional Chaotic Permutation and Fibonacci Q-Matrix Diffusion'], ...
    'FontSize',20,'FontWeight','bold','FontColor',[1 1 1], ...
    'BackgroundColor',navy,'HorizontalAlignment','center');
place(lblTitle,1,1);

gFlow = uigridlayout(g1,[1 7]);
place(gFlow,2,1);
gFlow.ColumnSpacing = 6;
gFlow.Padding = [0 0 0 0];
mkFlowSteps(gFlow,{ ...
    sprintf('Plain image I\n(grayscale, zero-padded to even M x N)'), ...
    sprintf('6-D chaotic ODE\node45 over [0,10], MN samples\nL = row sums, S = sort(L)'), ...
    sprintf('Pixel permutation\nR = P(S)'), ...
    sprintf('Fibonacci NN selector\n4-8-5 network\nq in {1..5} per 2x2 block'), ...
    sprintf('Q-matrix diffusion\nC = mod(B * Q^k, 256)\nk = n + q - 1'), ...
    sprintf('Repeat for R rounds\n(output feeds next round)'), ...
    sprintf('Cipher image\n+ key data SS\n(permutation, qIndex)')}, navy);

gText = uigridlayout(g1,[1 2]);
place(gText,3,1);
techText = { ...
    'PROPOSED TECHNIQUE (as implemented in Encrypt.m / Decrypt.m)'; ...
    ' '; ...
    '1. Six-dimensional chaotic permutation: the initial state comes from the image, x1 = (sum(P)+MN)/(MN+2^23), x(k) = mod(x(k-1)*1e6,1). The 6-D ODE (a=10, b=8/3, c=28, d=-1, e=8, r=3) is integrated with ode45; the six states are summed at each of the MN samples and sorted to give the pixel permutation S.'; ...
    ' '; ...
    '2. Fibonacci-initialised neural-network selector (fibonacci_nn_qindex.m): a 4-8-5 network whose weights are Fibonacci numbers (mod 257, scaled to [-1,1)) chooses q in {1..5} for every 2x2 block from block row, block column, seed and round number.'; ...
    ' '; ...
    '3. Fibonacci Q-matrix diffusion: each 2x2 block B becomes mod(B*Q^k, 256), with k = n+q-1 and Q^k = [F(k+1) F(k); F(k) F(k-1)].'; ...
    ' '; ...
    'Decryption goes through the rounds in reverse: multiply each block by the inverse of Q^k (modulo 256), then undo the stored permutation. It needs the key data SS produced by Encrypt, and n.'};
taTech = uitextarea(gText,'Value',techText,'Editable','off');
place(taTech,1,1);
featText = { ...
    'MAIN FEATURES'; ...
    ' '; ...
    '- Uses your original Encrypt.m, Decrypt.m and fibonacci_nn_qindex.m without modification.'; ...
    '- Odd-sized images are zero-padded by Encrypt and cropped after decryption using SS{1}.originalSize.'; ...
    '- Multiple rounds, adjustable Fibonacci Q-power n and secret seed.'; ...
    '- Live metrics: encryption/decryption time, MSE, PSNR, histograms, entropy, mean, standard deviation, chi-square, NPCR, UACI, adjacent-pixel correlation.'; ...
    '- Live experiments: NPCR/UACI versus rounds, Q-power sweep, key sensitivity.'; ...
    '- Recorded results from your experiment logs are shown next to live results and always labelled "Recorded".'; ...
    '- All tables can be exported to Excel (.xlsx) or CSV from Tab 7.'};
taFeat = uitextarea(gText,'Value',featText,'Editable','off');
place(taFeat,1,2);
noteText = { ...
    'DATA PROVENANCE'; ...
    'Recorded = numbers transcribed from your uploaded experiment output (main_fibonacci_nn, experiment_NPCR_UACI, experiment_Histogram, experiment_Qpower, experiment_key_sensitivity). They are never presented as live results.'; ...
    'Live = calculated on this computer when you press a Run / Encrypt / Decrypt button. Timings depend on the machine and are single runs (not averaged). Experiment .m files were not supplied, so any detail they do not state (e.g. rounds used in the histogram and Q-power runs) is marked "n/a" and the live reconstruction is described in the relevant tab.'};
taNote = uitextarea(g1,'Value',noteText,'Editable','off');
place(taNote,4,1);

%% ==================================================================
%  TAB 2 : ENCRYPT / DECRYPT
%  ==================================================================
g2 = uigridlayout(tab2,[1 2]);
g2.ColumnWidth = {330,'1x'};
pnlCtl2 = uipanel(g2,'Title','Controls');
place(pnlCtl2,1,1);
gCtl2 = uigridlayout(pnlCtl2,[12 2]);
gCtl2.RowHeight = {22,32,32,32,54,22,28,28,28,38,38,'1x'};
gCtl2.ColumnWidth = {'1x','1x'};

hdr2a = mkLabel(gCtl2,'INPUT IMAGE','FontWeight','bold','FontColor',navy);
place(hdr2a,1,[1 2]);
btnLoad = uibutton(gCtl2,'push','Text','Load image from computer...', ...
    'ButtonPushedFcn',@(~,~) onLoadFile());
place(btnLoad,2,[1 2]);
btnLena = uibutton(gCtl2,'push','Text','Lena', ...
    'ButtonPushedFcn',@(~,~) onLoadStandard('Lena'));
place(btnLena,3,1);
btnBaboon = uibutton(gCtl2,'push','Text','Baboon', ...
    'ButtonPushedFcn',@(~,~) onLoadStandard('Baboon'));
place(btnBaboon,3,2);
btnPeppers = uibutton(gCtl2,'push','Text','Peppers', ...
    'ButtonPushedFcn',@(~,~) onLoadStandard('Peppers'));
place(btnPeppers,4,[1 2]);
lblInfo2 = mkLabel(gCtl2,'No image loaded.');
place(lblInfo2,5,[1 2]);
hdr2b = mkLabel(gCtl2,'PARAMETERS','FontWeight','bold','FontColor',navy);
place(hdr2b,6,[1 2]);
lblR = mkLabel(gCtl2,'Rounds (R)');            place(lblR,7,1);
editRounds = uieditfield(gCtl2,'numeric','Value',2,'Limits',[1 20], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editRounds,7,2);
lblN = mkLabel(gCtl2,'Q-power n (1..40)');     place(lblN,8,1);
editN = uieditfield(gCtl2,'numeric','Value',10,'Limits',[1 40], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editN,8,2);
lblS = mkLabel(gCtl2,'Secret seed');           place(lblS,9,1);
editSeed = uieditfield(gCtl2,'numeric','Value',12345,'Limits',[-1e9 1e9], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editSeed,9,2);
btnEncrypt = uibutton(gCtl2,'push','Text','ENCRYPT','FontWeight','bold', ...
    'BackgroundColor',navy,'FontColor',[1 1 1], ...
    'ButtonPushedFcn',@(~,~) onEncrypt());
place(btnEncrypt,10,[1 2]);
btnDecrypt = uibutton(gCtl2,'push','Text','DECRYPT','FontWeight','bold', ...
    'BackgroundColor',cRec,'FontColor',[1 1 1], ...
    'ButtonPushedFcn',@(~,~) onDecrypt());
place(btnDecrypt,11,[1 2]);
lblStatus2 = mkLabel(gCtl2,'Load an image to begin.','FontColor',navy, ...
    'VerticalAlignment','top');
place(lblStatus2,12,[1 2]);

gView2 = uigridlayout(g2,[2 3]);
place(gView2,1,2);
gView2.RowHeight = {'1x',230};
axOrig = uiaxes(gView2);  place(axOrig,1,1);  blankAxes(axOrig,'Original image');
axEnc  = uiaxes(gView2);  place(axEnc,1,2);   blankAxes(axEnc,'Encrypted image');
axDec  = uiaxes(gView2);  place(axDec,1,3);   blankAxes(axDec,'Decrypted image');
tblRes2 = uitable(gView2,'ColumnName',{'Metric','Value'},'RowName',{}, ...
    'ColumnWidth',{280,'auto'},'Data',{'Status','No image loaded'});
place(tblRes2,2,[1 3]);

%% ==================================================================
%  TAB 3 : HISTOGRAM & ENTROPY
%  ==================================================================
g3 = uigridlayout(tab3,[3 2]);
g3.RowHeight = {66,'1x',260};
gCtl3 = uigridlayout(g3,[2 4]);
place(gCtl3,1,[1 2]);
gCtl3.RowHeight = {28,28};
gCtl3.ColumnWidth = {80,260,230,260};
lbl3a = mkLabel(gCtl3,'Image');  place(lbl3a,1,1);
ddHistImg = uidropdown(gCtl3,'Items',imgChoices,'Value',imgChoices{1});
place(ddHistImg,1,2);
btnHistRun = uibutton(gCtl3,'push','Text','Run live analysis (selected)', ...
    'ButtonPushedFcn',@(~,~) onRunHist(false));
place(btnHistRun,1,3);
btnHistAll = uibutton(gCtl3,'push','Text','Run live analysis (Lena+Baboon+Peppers)', ...
    'ButtonPushedFcn',@(~,~) onRunHist(true));
place(btnHistAll,1,4);
lblStatus3 = mkLabel(gCtl3,['Uses rounds, n and seed from Tab 2. Histograms are always live ' ...
    '(the logs contain summary values only).'],'FontColor',navy);
place(lblStatus3,2,[1 4]);
axHistO = uiaxes(g3);  place(axHistO,2,1);  title(axHistO,'Original histogram');
axHistE = uiaxes(g3);  place(axHistE,2,2);  title(axHistE,'Encrypted histogram');
tblHistDetail = uitable(g3,'RowName',{}, ...
    'ColumnName',{'Metric','Live: original','Live: encrypted','Recorded: original','Recorded: encrypted'}, ...
    'ColumnWidth',{190,120,120,130,130});
place(tblHistDetail,3,1);
tblHistCmp = uitable(g3,'RowName',{}, ...
    'ColumnName',{'Source','Image','Entropy (orig)','Entropy (enc)','Mean (enc)','Std (enc)','Chi-square (enc)','Enc. time (s)'}, ...
    'ColumnWidth',{70,70,85,85,75,75,100,85});
place(tblHistCmp,3,2);

%% ==================================================================
%  TAB 4 : DIFFERENTIAL ANALYSIS
%  ==================================================================
g4 = uigridlayout(tab4,[3 3]);
g4.RowHeight = {66,'1x',230};
g4.ColumnWidth = {'1x','1x',360};
gCtl4 = uigridlayout(g4,[2 9]);
place(gCtl4,1,[1 3]);
gCtl4.RowHeight = {28,28};
gCtl4.ColumnWidth = {60,230,90,60,110,60,60,190,130};
lbl4a = mkLabel(gCtl4,'Image');       place(lbl4a,1,1);
ddDiffImg = uidropdown(gCtl4,'Items',imgChoices,'Value',imgChoices{1});
place(ddDiffImg,1,2);
lbl4b = mkLabel(gCtl4,'Max rounds');  place(lbl4b,1,3);
editDiffRounds = uieditfield(gCtl4,'numeric','Value',5,'Limits',[1 10], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editDiffRounds,1,4);
lbl4c = mkLabel(gCtl4,'Modified pixel (row, col)');  place(lbl4c,1,5);
editDiffRow = uieditfield(gCtl4,'numeric','Value',256,'Limits',[1 100000], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editDiffRow,1,6);
editDiffCol = uieditfield(gCtl4,'numeric','Value',256,'Limits',[1 100000], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editDiffCol,1,7);
btnDiffRun = uibutton(gCtl4,'push','Text','Run live NPCR/UACI vs rounds', ...
    'ButtonPushedFcn',@(~,~) onRunDiff());
place(btnDiffRun,1,8);
btnDiffClear = uibutton(gCtl4,'push','Text','Clear live results', ...
    'ButtonPushedFcn',@(~,~) onClearDiff());
place(btnDiffClear,1,9);
lblStatus4 = mkLabel(gCtl4,['Live test: image 2 = image 1 with one pixel increased by 1 (mod 256); ' ...
    'both are encrypted with the same n and seed (from Tab 2).'],'FontColor',navy);
place(lblStatus4,2,[1 9]);
axNpcr = uiaxes(g4);  place(axNpcr,2,1);
axUaci = uiaxes(g4);  place(axUaci,2,2);
diffText = { ...
    'WHAT NPCR AND UACI MEASURE'; ...
    ' '; ...
    'NPCR (Number of Pixels Change Rate): percentage of pixel positions at which two cipher images differ. NPCR = 100 * (number of C1(i,j) ~= C2(i,j)) / (M*N).'; ...
    ' '; ...
    'UACI (Unified Average Changing Intensity): mean absolute intensity difference between the two cipher images, as a percentage of 255. UACI = 100 * mean(|C1-C2|) / 255.'; ...
    ' '; ...
    'They are used to judge how strongly a tiny change in the plain image (or key) changes the cipher. For two independent uniformly random 8-bit images the expected values are about 99.61% (NPCR) and 33.46% (UACI) - shown as dotted reference lines (literature values, not measured here).'; ...
    ' '; ...
    'The recorded log does not state which image or which pixel change was used, so the live test is a reconstruction (single pixel +1) and need not match the recorded numbers exactly.'};
taDiff = uitextarea(g4,'Value',diffText,'Editable','off');
place(taDiff,2,3);
tblDiff = uitable(g4,'RowName',{}, ...
    'ColumnName',{'Rounds','NPCR % (rec.)','UACI % (rec.)','Changed px (rec.)','Time 1 s (rec.)','Time 2 s (rec.)', ...
                  'NPCR % (live)','UACI % (live)','Changed px (live)','Time 1 s (live)','Time 2 s (live)'});
place(tblDiff,3,[1 3]);

%% ==================================================================
%  TAB 5 : Q-POWER ANALYSIS
%  ==================================================================
g5 = uigridlayout(tab5,[3 1]);
g5.RowHeight = {66,'1x',230};
gCtl5 = uigridlayout(g5,[2 7]);
place(gCtl5,1,1);
gCtl5.RowHeight = {28,28};
gCtl5.ColumnWidth = {110,110,110,90,230,230,140};
chkQLena = uicheckbox(gCtl5,'Text','Lena','Value',true, ...
    'ValueChangedFcn',@(~,~) refreshQ());
place(chkQLena,1,1);
chkQPeppers = uicheckbox(gCtl5,'Text','Peppers','Value',true, ...
    'ValueChangedFcn',@(~,~) refreshQ());
place(chkQPeppers,1,2);
chkQBaboon = uicheckbox(gCtl5,'Text','Baboon','Value',true, ...
    'ValueChangedFcn',@(~,~) refreshQ());
place(chkQBaboon,1,3);
lbl5a = mkLabel(gCtl5,'Live image');  place(lbl5a,1,4);
ddQImg = uidropdown(gCtl5,'Items',imgChoices,'Value',imgChoices{1});
place(ddQImg,1,5);
btnQRun = uibutton(gCtl5,'push','Text','Run live Q-power sweep', ...
    'ButtonPushedFcn',@(~,~) onRunQ());
place(btnQRun,1,6);
btnQClear = uibutton(gCtl5,'push','Text','Clear live', ...
    'ButtonPushedFcn',@(~,~) onClearQ());
place(btnQClear,1,7);
lblStatus5 = mkLabel(gCtl5,['Solid lines = recorded (your experiment_Qpower log, n = 1,2,3,5,10,15,20). ' ...
    'Dashed lines = live run (rounds and seed from Tab 2). Correlations are of the cipher image.'],'FontColor',navy);
place(lblStatus5,2,[1 7]);
gAx5 = uigridlayout(g5,[2 2]);
place(gAx5,2,1);
axQEnt = uiaxes(gAx5);  place(axQEnt,1,1);
axQH   = uiaxes(gAx5);  place(axQH,1,2);
axQV   = uiaxes(gAx5);  place(axQV,2,1);
axQT   = uiaxes(gAx5);  place(axQT,2,2);
tblQ = uitable(g5,'RowName',{}, ...
    'ColumnName',{'Source','Image','n','Rounds','MSE','PSNR (dB)','Entropy','Horiz. corr.','Vert. corr.','Enc. time (s)'});
place(tblQ,3,1);

%% ==================================================================
%  TAB 6 : KEY SENSITIVITY
%  ==================================================================
g6 = uigridlayout(tab6,[3 3]);
g6.RowHeight = {66,'1x',300};
g6.ColumnWidth = {'1x','1x','1x'};
gCtl6 = uigridlayout(g6,[2 7]);
place(gCtl6,1,[1 3]);
gCtl6.RowHeight = {28,28};
gCtl6.ColumnWidth = {60,230,70,110,70,110,230};
lbl6a = mkLabel(gCtl6,'Image');  place(lbl6a,1,1);
ddKeyImg = uidropdown(gCtl6,'Items',imgChoices,'Value',imgChoices{1});
place(ddKeyImg,1,2);
lbl6b = mkLabel(gCtl6,'Seed 1');  place(lbl6b,1,3);
editSeed1 = uieditfield(gCtl6,'numeric','Value',12345,'Limits',[-1e9 1e9], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editSeed1,1,4);
lbl6c = mkLabel(gCtl6,'Seed 2');  place(lbl6c,1,5);
editSeed2 = uieditfield(gCtl6,'numeric','Value',12344,'Limits',[-1e9 1e9], ...
    'RoundFractionalValues','on','ValueDisplayFormat','%.0f');
place(editSeed2,1,6);
btnKeyRun = uibutton(gCtl6,'push','Text','Run key-sensitivity experiment', ...
    'FontWeight','bold','ButtonPushedFcn',@(~,~) onRunKey());
place(btnKeyRun,1,7);
lblStatus6 = mkLabel(gCtl6,'Uses rounds and n from Tab 2.','FontColor',navy);
place(lblStatus6,2,[1 7]);
gAx6 = uigridlayout(g6,[1 5]);
place(gAx6,2,[1 3]);
axK1 = uiaxes(gAx6);  place(axK1,1,1);  blankAxes(axK1,'Cipher (seed 1)');
axK2 = uiaxes(gAx6);  place(axK2,1,2);  blankAxes(axK2,'Cipher (seed 2)');
axKD = uiaxes(gAx6);  place(axKD,1,3);  blankAxes(axKD,'|C1 - C2|');
axKC = uiaxes(gAx6);  place(axKC,1,4);  blankAxes(axKC,'Correct-key decryption');
axKW = uiaxes(gAx6);  place(axKW,1,5);  blankAxes(axKW,'Wrong-key decryption');
tblKeyLive = uitable(g6,'RowName',{},'ColumnName',{'Live result','Value'}, ...
    'ColumnWidth',{210,'auto'},'Data',{'Status','Not run yet'});
place(tblKeyLive,3,1);
tblKeyRec = uitable(g6,'RowName',{}, ...
    'ColumnName',{'Recorded','Key1','Key2','NPCR %','UACI %','MSE k1','MSE k2','Wrong-key MSE'}, ...
    'ColumnWidth',{60,50,50,70,70,50,50,'auto'});
place(tblKeyRec,3,2);
keyText = { ...
    'EXPERIMENT DESIGN'; ...
    '1. The same plain image is encrypted with seed 1 and seed 2 (same rounds and n). NPCR and UACI compare the two cipher images.'; ...
    '2. Correct-key decryption: each cipher is decrypted with its own key data (SS1 or SS2). Expected MSE = 0.'; ...
    '3. Wrong-key decryption: cipher C1 is decrypted with the key data SS2 produced by seed 2. This follows the key handling of your code: Decrypt(I_enc, SS, n) takes the key-data cell SS, not the seed. experiment_key_sensitivity.m was not supplied, so this is a reconstruction; compare with the recorded wrong-key MSE.'; ...
    ' '; ...
    'OBSERVATIONS ABOUT THE IMPLEMENTATION (not security claims)'; ...
    '- The seed only enters through mod(seed,997)/997 in fibonacci_nn_qindex. The chaotic permutation of round 1 is derived from the image itself, so it is identical for both seeds; the seed-dependent difference arises through the q-map and, from round 2, through the changed intermediate image.'; ...
    '- Seeds that are equal modulo 997 give identical selector maps.'; ...
    '- Decryption requires SS (stored permutations and q-maps), so SS is part of the key material.'; ...
    '- Results are for the tested images and parameters only.'};
taKey = uitextarea(g6,'Value',keyText,'Editable','off');
place(taKey,3,3);

%% ==================================================================
%  TAB 7 : CONSOLIDATED RESULTS
%  ==================================================================
g7 = uigridlayout(tab7,[2 1]);
g7.RowHeight = {40,'1x'};
gCtl7 = uigridlayout(g7,[1 4]);
place(gCtl7,1,1);
gCtl7.ColumnWidth = {150,200,260,'1x'};
btnConsRefresh = uibutton(gCtl7,'push','Text','Refresh tables', ...
    'ButtonPushedFcn',@(~,~) refreshConsolidated());
place(btnConsRefresh,1,1);
btnExportX = uibutton(gCtl7,'push','Text','Export to Excel (.xlsx)', ...
    'ButtonPushedFcn',@(~,~) onExportXlsx());
place(btnExportX,1,2);
btnExportC = uibutton(gCtl7,'push','Text','Export to CSV (one file per table)', ...
    'ButtonPushedFcn',@(~,~) onExportCsv());
place(btnExportC,1,3);
lblStatus7 = mkLabel(gCtl7,'Rows marked "Recorded" come from your logs; "Live" rows from this session. n/a = not stated in the log.', ...
    'FontColor',navy);
place(lblStatus7,1,4);
tgCons = uitabgroup(g7);
place(tgCons,2,1);
tblCons1 = mkTableTab(tgCons,'Performance (time, MSE, PSNR)');
tblCons2 = mkTableTab(tgCons,'Histogram / entropy / chi-square');
tblCons3 = mkTableTab(tgCons,'NPCR / UACI');
tblCons4 = mkTableTab(tgCons,'Q-power / correlation');
tblCons5 = mkTableTab(tgCons,'Key sensitivity');

%% Initial content of tables / plots
refreshHistCompare();
refreshDiffPlots();
refreshQ();
refreshKeyRec();
refreshConsolidated();

%% ==================================================================
%  NESTED CALLBACKS AND HELPERS (share the variables above)
%  ==================================================================

    function onTabChanged()
        if tg.SelectedTab == tab7
            refreshConsolidated();
        end
    end

    % ----------------------------- image handling -------------------
    function [I,nm] = resolveImage(choice)
        I = [];  nm = '';
        if strcmp(choice,imgChoices{1})
            if isempty(st.img)
                uialert(fig,'Load an image in Tab 2 first.','No image');
                return;
            end
            I = st.img;  nm = st.imgName;
            return;
        end
        [I,nm] = loadStandardImage(choice,appDir);
        if isempty(I)
            [f,p] = uigetfile({'*.png;*.jpg;*.jpeg;*.bmp;*.tif;*.tiff','Image files'}, ...
                ['Locate the ' choice ' image']);
            figure(fig);
            if isequal(f,0)
                uialert(fig,[choice ' image not found next to the application. Place ' ...
                    'lena_gray.png, baboon.png and peppers.png in the same folder.'],'Image missing');
                return;
            end
            try
                I = readGray(fullfile(p,f));
                nm = choice;
            catch ME
                I = [];  nm = '';
                uialert(fig,ME.message,'Could not read image');
            end
        end
    end

    function onLoadFile()
        [f,p] = uigetfile({'*.png;*.jpg;*.jpeg;*.bmp;*.tif;*.tiff','Image files'}, ...
            'Select an image');
        figure(fig);
        if isequal(f,0), return; end
        try
            I = readGray(fullfile(p,f));
        catch ME
            uialert(fig,ME.message,'Could not read image');
            return;
        end
        setImage(I,f);
    end

    function onLoadStandard(key)
        [I,nm] = resolveImage(key);
        if ~isempty(I)
            setImage(I,nm);
        end
    end

    function setImage(I,nm)
        st.img = I;  st.imgName = nm;
        st.enc = [];  st.SS = [];  st.dec = [];
        st.encTime = NaN;  st.decTime = NaN;  st.encParams = [NaN NaN NaN];
        st.mse = NaN;  st.psnr = NaN;
        showImage(axOrig,I,['Original: ' nm]);
        blankAxes(axEnc,'Encrypted image');
        blankAxes(axDec,'Decrypted image');
        lblInfo2.Text = sprintf('%s\n%d x %d, uint8 grayscale',nm,size(I,1),size(I,2));
        setMsg(lblStatus2,'Image loaded. Set parameters and press ENCRYPT.','info');
        updateResultsTable();
    end

    function [ok,rounds,n,seed] = readParams()
        rounds = editRounds.Value;  n = editN.Value;  seed = editSeed.Value;
        ok = true;
        if ~isfinite(rounds) || rounds < 1 || rounds ~= floor(rounds) || ...
           ~isfinite(n) || n < 1 || n ~= floor(n) || ~isfinite(seed)
            ok = false;
            uialert(fig,'Rounds and n must be positive integers and the seed must be a number.', ...
                'Invalid parameters');
        end
    end

    % ----------------------------- TAB 2 ----------------------------
    function onEncrypt()
        if isempty(st.img)
            uialert(fig,'Load an image first.','No image');
            return;
        end
        [ok,rounds,n,seed] = readParams();
        if ~ok, return; end
        setMsg(lblStatus2,'Encrypting... (this can take several seconds)','info');
        try
            tic;
            [E,SSk] = Encrypt(st.img,rounds,n,seed);
            t = toc;
        catch ME
            setMsg(lblStatus2,['Encryption failed: ' ME.message],'bad');
            return;
        end
        st.enc = E;  st.SS = SSk;  st.encTime = t;
        st.encParams = [rounds n seed];
        st.dec = [];  st.decTime = NaN;  st.mse = NaN;  st.psnr = NaN;
        showImage(axEnc,E,'Encrypted image');
        blankAxes(axDec,'Decrypted image');
        setMsg(lblStatus2,sprintf('Encryption finished in %.4f s. Press DECRYPT.',t),'info');
        updateResultsTable();
    end

    function onDecrypt()
        if isempty(st.enc)
            uialert(fig,'Encrypt an image first.','Nothing to decrypt');
            return;
        end
        nDec = editN.Value;
        setMsg(lblStatus2,'Decrypting...','info');
        try
            tic;
            D = Decrypt(st.enc,st.SS,nDec);
            tD = toc;
            D = cropTo(D,st.SS);
        catch ME
            setMsg(lblStatus2,['Decryption failed: ' ME.message],'bad');
            return;
        end
        st.dec = D;  st.decTime = tD;
        st.mse = mseOf(st.img,D);
        st.psnr = psnrOf(st.mse);
        showImage(axDec,D,'Decrypted image');
        exact = isequal(size(D),size(st.img)) && st.mse == 0;
        if exact
            setMsg(lblStatus2,sprintf('EXACT RECOVERY ACHIEVED  (MSE = 0, PSNR = Inf).\nDecryption time %.4f s.',tD),'ok');
        else
            msg = sprintf('NOT an exact recovery. MSE = %.6f, PSNR = %.4f dB.',st.mse,st.psnr);
            if nDec ~= st.encParams(2)
                msg = [msg sprintf('\nn used for decryption (%d) differs from n used for encryption (%d).', ...
                    nDec,st.encParams(2))];
            end
            setMsg(lblStatus2,msg,'bad');
        end
        updateResultsTable();
        if nDec == st.encParams(2)
            if exact, exStr = 'Yes'; else, exStr = 'No'; end
            row = {'Live',st.imgName,st.encParams(1),st.encParams(2),st.encParams(3), ...
                   st.encTime,tD,st.mse,st.psnr,exStr};
            st.live.perf = upsert(st.live.perf,row,[2 3 4 5]);
        end
    end

    function updateResultsTable()
        if isempty(st.img)
            tblRes2.Data = {'Status','No image loaded'};
            return;
        end
        rows = {'Image',st.imgName; ...
                'Original size',sprintf('%d x %d',size(st.img,1),size(st.img,2))};
        if ~isempty(st.enc)
            rows(end+1,:) = {'Encrypted size (even-padded)',sprintf('%d x %d',size(st.enc,1),size(st.enc,2))};
            rows(end+1,:) = {'Rounds / n / seed',sprintf('%d / %d / %.0f',st.encParams(1),st.encParams(2),st.encParams(3))};
            rows(end+1,:) = {'Encryption time (s)',sprintf('%.6f',st.encTime)};
        end
        if ~isempty(st.dec)
            rows(end+1,:) = {'Decryption time (s)',sprintf('%.6f',st.decTime)};
            rows(end+1,:) = {'MSE (original vs decrypted)',sprintf('%.10f',st.mse)};
            rows(end+1,:) = {'PSNR (dB)',fmtNum(st.psnr)};
            if st.mse == 0
                rows(end+1,:) = {'Exact recovery','YES - decrypted image identical to original'};
            else
                rows(end+1,:) = {'Exact recovery','NO'};
            end
        end
        rows(end+1,:) = {'Source of values','LIVE (calculated now)'};
        tblRes2.Data = rows;
    end

    % ----------------------------- TAB 3 ----------------------------
    function onRunHist(allThree)
        [ok,rounds,n,seed] = readParams();
        if ~ok, return; end
        if allThree
            choices = {'Lena','Baboon','Peppers'};
        else
            choices = {ddHistImg.Value};
        end
        for ii = 1:numel(choices)
            [I,nm] = resolveImage(choices{ii});
            if isempty(I), continue; end
            setMsg(lblStatus3,sprintf('Running live analysis for %s (encrypt + decrypt)...',nm),'info');
            try
                r = analyzeHistogram(I,rounds,n,seed);
            catch ME
                setMsg(lblStatus3,['Analysis failed: ' ME.message],'bad');
                return;
            end
            showHist(axHistO,r.cOrig,['Original histogram: ' nm],cRec);
            showHist(axHistE,r.cEnc,['Encrypted histogram: ' nm],cLive);
            idx = matchName(nm,REC.names);
            if idx > 0, rec = REC.hist(idx,:); else, rec = NaN(1,9); end
            rows = { ...
                'Entropy (bits)',          r.entO,  r.entE,  rec(1), rec(4); ...
                'Mean intensity',          r.meanO, r.meanE, rec(2), rec(5); ...
                'Standard deviation',      r.stdO,  r.stdE,  rec(3), rec(6); ...
                'Chi-square (vs uniform)', NaN,     r.chi,   NaN,    rec(7); ...
                'Encryption time (s)',     NaN,     r.tEnc,  NaN,    rec(8); ...
                'Decrypt-vs-original MSE', NaN,     r.mseDec,NaN,    rec(9)};
            tblHistDetail.Data = fmtCell(rows);
            row = {'Live',nm,rounds,n,seed,r.entO,r.meanO,r.stdO,r.entE,r.meanE,r.stdE,r.chi,r.tEnc,r.mseDec};
            st.live.hist = upsert(st.live.hist,row,[2 3 4 5]);
            refreshHistCompare();
        end
        setMsg(lblStatus3,'Live analysis finished. Recorded columns are blank (n/a) for images that are not Lena/Baboon/Peppers.','ok');
    end

    function refreshHistCompare()
        rows = cell(0,8);
        for ii = 1:size(REC.hist,1)
            h = REC.hist(ii,:);
            rows(end+1,:) = {'Recorded',REC.names{ii},h(1),h(4),h(5),h(6),h(7),h(8)}; %#ok<AGROW>
        end
        for ii = 1:size(st.live.hist,1)
            rows(end+1,:) = st.live.hist(ii,[1 2 6 9 10 11 12 13]); %#ok<AGROW>
        end
        tblHistCmp.Data = fmtCell(rows);
    end

    % ----------------------------- TAB 4 ----------------------------
    function onRunDiff()
        [I,nm] = resolveImage(ddDiffImg.Value);
        if isempty(I), return; end
        [ok,~,n,seed] = readParams();
        if ~ok, return; end
        maxR = round(editDiffRounds.Value);
        pr = round(editDiffRow.Value);  pc = round(editDiffCol.Value);
        [M,N] = size(I);
        if pr < 1 || pr > M || pc < 1 || pc > N
            uialert(fig,sprintf('Modified pixel must lie inside the %d x %d image.',M,N),'Invalid pixel');
            return;
        end
        I2 = I;
        I2(pr,pc) = uint8(mod(double(I(pr,pc)) + 1,256));
        res = zeros(maxR,6);
        for r = 1:maxR
            setMsg(lblStatus4,sprintf('%s: encrypting with %d of %d rounds (two images)...',nm,r,maxR),'info');
            try
                tic;  C1 = Encrypt(I,r,n,seed);   t1 = toc;
                tic;  C2 = Encrypt(I2,r,n,seed);  t2 = toc;
            catch ME
                setMsg(lblStatus4,['Failed: ' ME.message],'bad');
                return;
            end
            [np,ua,ch] = npcrUaci(C1,C2);
            res(r,:) = [r np ua ch t1 t2];
            row = {'Live',nm,r,n,seed,sprintf('(%d,%d)',pr,pc),np,ua,ch,numel(C1),t1,t2};
            st.live.diff = upsert(st.live.diff,row,[2 3 4 5 6]);
            st.diffLive = res(1:r,:);
            refreshDiffPlots();
        end
        setMsg(lblStatus4,sprintf('Live run finished for %s (pixel (%d,%d) +1).',nm,pr,pc),'ok');
    end

    function onClearDiff()
        st.diffLive = [];
        st.live.diff = {};
        refreshDiffPlots();
        setMsg(lblStatus4,'Live differential results cleared.','info');
    end

    function refreshDiffPlots()
        resetAx(axNpcr);  resetAx(axUaci);
        nRec = numel(REC.diff.rounds);
        xmax = max([nRec; size(st.diffLive,1)]);
        plot(axNpcr,REC.diff.rounds,REC.diff.npcr,'-o','LineWidth',1.6,'Color',cRec, ...
            'MarkerFaceColor',cRec,'DisplayName','Recorded (log)');
        plot(axUaci,REC.diff.rounds,REC.diff.uaci,'-o','LineWidth',1.6,'Color',cRec, ...
            'MarkerFaceColor',cRec,'DisplayName','Recorded (log)');
        if ~isempty(st.diffLive)
            plot(axNpcr,st.diffLive(:,1),st.diffLive(:,2),'--s','LineWidth',1.6,'Color',cLive, ...
                'MarkerFaceColor',cLive,'DisplayName','Live (this session)');
            plot(axUaci,st.diffLive(:,1),st.diffLive(:,3),'--s','LineWidth',1.6,'Color',cLive, ...
                'MarkerFaceColor',cLive,'DisplayName','Live (this session)');
        end
        plot(axNpcr,[1 xmax],[99.6094 99.6094],':k','DisplayName','Ideal random 8-bit (literature, 99.6094)');
        plot(axUaci,[1 xmax],[33.4635 33.4635],':k','DisplayName','Ideal random 8-bit (literature, 33.4635)');
        title(axNpcr,'NPCR versus number of rounds');
        title(axUaci,'UACI versus number of rounds');
        xlabel(axNpcr,'Rounds');  ylabel(axNpcr,'NPCR (%)');
        xlabel(axUaci,'Rounds');  ylabel(axUaci,'UACI (%)');
        axNpcr.XTick = 1:xmax;  axUaci.XTick = 1:xmax;
        legend(axNpcr,'show','Location','best');
        legend(axUaci,'show','Location','best');
        grid(axNpcr,'on');  grid(axUaci,'on');
        % table
        nRows = xmax;
        rows = cell(nRows,11);
        for ii = 1:nRows
            rows(ii,:) = {ii,NaN,NaN,NaN,NaN,NaN,NaN,NaN,NaN,NaN,NaN};
            if ii <= nRec
                rows(ii,2:6) = {REC.diff.npcr(ii),REC.diff.uaci(ii),REC.diff.changed(ii), ...
                                REC.diff.t1(ii),REC.diff.t2(ii)};
            end
            if ii <= size(st.diffLive,1)
                rows(ii,7:11) = {st.diffLive(ii,2),st.diffLive(ii,3),st.diffLive(ii,4), ...
                                 st.diffLive(ii,5),st.diffLive(ii,6)};
            end
        end
        tblDiff.Data = fmtCell(rows);
    end

    % ----------------------------- TAB 5 ----------------------------
    function onRunQ()
        [I,nm] = resolveImage(ddQImg.Value);
        if isempty(I), return; end
        [ok,rounds,~,seed] = readParams();
        if ~ok, return; end
        nList = REC.q.n;
        nL = numel(nList);
        mseA = zeros(1,nL);  entA = zeros(1,nL);  hA = zeros(1,nL);
        vA = zeros(1,nL);    tA = zeros(1,nL);
        for ii = 1:nL
            setMsg(lblStatus5,sprintf('%s: n = %d (%d of %d)...',nm,nList(ii),ii,nL),'info');
            try
                tic;
                [E,SSk] = Encrypt(I,rounds,nList(ii),seed);
                tA(ii) = toc;
                D = cropTo(Decrypt(E,SSk,nList(ii)),SSk);
            catch ME
                setMsg(lblStatus5,['Failed: ' ME.message],'bad');
                return;
            end
            mseA(ii) = mseOf(I,D);
            entA(ii) = computeEntropy(histCounts(E));
            hA(ii) = adjCorr(E,'h');
            vA(ii) = adjCorr(E,'v');
            row = {'Live',nm,nList(ii),rounds,mseA(ii),psnrOf(mseA(ii)),entA(ii),hA(ii),vA(ii),tA(ii)};
            st.live.q = upsert(st.live.q,row,[2 3 4]);
        end
        if ~isempty(st.qLive)
            keep = ~strcmp({st.qLive.name},nm);
            st.qLive = st.qLive(keep);
        end
        st.qLive(end+1) = struct('name',nm,'rounds',rounds,'seed',seed,'n',nList, ...
            'mse',mseA,'ent',entA,'h',hA,'v',vA,'time',tA);
        refreshQ();
        setMsg(lblStatus5,sprintf('Live Q-power sweep finished for %s.',nm),'ok');
    end

    function onClearQ()
        st.qLive = st.qLive([]);
        st.live.q = {};
        refreshQ();
        setMsg(lblStatus5,'Live Q-power results cleared.','info');
    end

    function refreshQ()
        axs = {axQEnt,axQH,axQV,axQT};
        fld = {'ent','h','v','time'};
        ttl = {'Entropy of cipher image versus Q-power n', ...
               'Horizontal correlation versus Q-power n', ...
               'Vertical correlation versus Q-power n', ...
               'Encryption time versus Q-power n'};
        yl  = {'Entropy (bits)','Correlation coefficient','Correlation coefficient','Time (s)'};
        cols = [0.00 0.45 0.74; 0.85 0.33 0.10; 0.20 0.60 0.20];
        checked = [chkQLena.Value chkQPeppers.Value chkQBaboon.Value];
        for a = 1:4
            resetAx(axs{a});
            for s = 1:3
                if checked(s)
                    plot(axs{a},REC.q.n,REC.q.(fld{a})(s,:),'-o','LineWidth',1.4, ...
                        'Color',cols(s,:),'MarkerFaceColor',cols(s,:), ...
                        'DisplayName',[REC.q.names{s} ' (recorded)']);
                end
            end
            for k = 1:numel(st.qLive)
                idx = matchName(st.qLive(k).name,REC.q.names);
                if idx > 0, cc = cols(idx,:); else, cc = [0 0 0]; end
                plot(axs{a},st.qLive(k).n,st.qLive(k).(fld{a}),'--s','LineWidth',1.4, ...
                    'Color',cc,'DisplayName',[st.qLive(k).name ' (live)']);
            end
            title(axs{a},ttl{a});  xlabel(axs{a},'Q-power n');  ylabel(axs{a},yl{a});
            axs{a}.XTick = REC.q.n;
            grid(axs{a},'on');
            legend(axs{a},'show','Location','best');
        end
        rows = cell(0,10);
        for s = 1:3
            if checked(s)
                for k = 1:numel(REC.q.n)
                    rows(end+1,:) = {'Recorded',REC.q.names{s},REC.q.n(k),NaN,0,Inf, ...
                        REC.q.ent(s,k),REC.q.h(s,k),REC.q.v(s,k),REC.q.time(s,k)}; %#ok<AGROW>
                end
            end
        end
        rows = [rows; st.live.q];
        tblQ.Data = fmtCell(rows);
    end

    % ----------------------------- TAB 6 ----------------------------
    function onRunKey()
        [I,nm] = resolveImage(ddKeyImg.Value);
        if isempty(I), return; end
        [ok,rounds,n,~] = readParams();
        if ~ok, return; end
        s1 = editSeed1.Value;  s2 = editSeed2.Value;
        if s1 == s2
            uialert(fig,'Seed 1 and seed 2 must be different.','Invalid seeds');
            return;
        end
        try
            setMsg(lblStatus6,'Encrypting with seed 1...','info');
            tic;  [C1,SS1] = Encrypt(I,rounds,n,s1);  t1 = toc;
            setMsg(lblStatus6,'Encrypting with seed 2...','info');
            tic;  [C2,SS2] = Encrypt(I,rounds,n,s2);  t2 = toc;
            setMsg(lblStatus6,'Decrypting (correct and wrong key)...','info');
            D1 = cropTo(Decrypt(C1,SS1,n),SS1);
            D2 = cropTo(Decrypt(C2,SS2,n),SS2);
            Dw = cropTo(Decrypt(C1,SS2,n),SS1);   % wrong key: C1 with key data of seed 2
        catch ME
            setMsg(lblStatus6,['Failed: ' ME.message],'bad');
            return;
        end
        [np,ua,ch] = npcrUaci(C1,C2);
        mse1 = mseOf(I,D1);  mse2 = mseOf(I,D2);  mseW = mseOf(I,Dw);
        showImage(axK1,C1,sprintf('Cipher (seed %.0f)',s1));
        showImage(axK2,C2,sprintf('Cipher (seed %.0f)',s2));
        showImage(axKD,uint8(abs(double(C1)-double(C2))),'|C1 - C2|');
        showImage(axKC,D1,'Correct-key decryption');
        showImage(axKW,Dw,'Wrong-key decryption');
        rows = { ...
            'Image',nm; ...
            'Rounds / n',sprintf('%d / %d',rounds,n); ...
            'Seed 1 / Seed 2',sprintf('%.0f / %.0f',s1,s2); ...
            'Encryption time, seed 1 (s)',sprintf('%.6f',t1); ...
            'Encryption time, seed 2 (s)',sprintf('%.6f',t2); ...
            'Changed pixels',sprintf('%d of %d',ch,numel(C1)); ...
            'NPCR (%)',sprintf('%.6f',np); ...
            'UACI (%)',sprintf('%.6f',ua); ...
            'Correct-key MSE, key 1',sprintf('%.10f',mse1); ...
            'Correct-key MSE, key 2',sprintf('%.10f',mse2); ...
            'Wrong-key MSE (C1 with SS of seed 2)',sprintf('%.10f',mseW); ...
            'Wrong-key PSNR (dB)',fmtNum(psnrOf(mseW)); ...
            'Source of values','LIVE (calculated now)'};
        tblKeyLive.Data = rows;
        row = {'Live',nm,rounds,n,s1,s2,t1,t2,np,ua,mse1,mse2,mseW};
        st.live.key = upsert(st.live.key,row,[2 3 4 5 6]);
        setMsg(lblStatus6,'Key-sensitivity experiment finished.','ok');
    end

    function refreshKeyRec()
        rows = cell(3,8);
        for ii = 1:3
            rows(ii,:) = {REC.key.names{ii},REC.key.key1,REC.key.key2,REC.key.npcr(ii), ...
                REC.key.uaci(ii),REC.key.mse1(ii),REC.key.mse2(ii),REC.key.wrong(ii)};
        end
        tblKeyRec.Data = fmtCell(rows);
    end

    % ----------------------------- TAB 7 ----------------------------
    function sets = buildConsolidated()
        sets = struct('name',{},'cols',{},'data',{});
        % --- performance
        cols = {'Source','Image','Rounds','n','Seed','EncTime_s','DecTime_s','MSE','PSNR_dB','ExactRecovery'};
        d = cell(0,10);
        for ii = 1:3
            d(end+1,:) = {'Recorded',REC.names{ii},REC.perfParams(1),REC.perfParams(2),REC.perfParams(3), ...
                REC.perf.enc(ii),REC.perf.dec(ii),REC.perf.mse(ii),REC.perf.psnr(ii),'Yes'}; %#ok<AGROW>
        end
        d = [d; st.live.perf];
        sets(end+1) = struct('name','Performance','cols',{cols},'data',{d});
        % --- histogram
        cols = {'Source','Image','Rounds','n','Seed','Entropy_Orig','Mean_Orig','Std_Orig', ...
                'Entropy_Enc','Mean_Enc','Std_Enc','ChiSquare_Enc','EncTime_s','MSE_Dec'};
        d = cell(0,14);
        for ii = 1:3
            h = REC.hist(ii,:);
            d(end+1,:) = {'Recorded',REC.names{ii},NaN,NaN,NaN,h(1),h(2),h(3),h(4),h(5),h(6),h(7),h(8),h(9)}; %#ok<AGROW>
        end
        d = [d; st.live.hist];
        sets(end+1) = struct('name','Histogram','cols',{cols},'data',{d});
        % --- NPCR / UACI
        cols = {'Source','Image','Rounds','n','Seed','ModifiedPixel','NPCR_pct','UACI_pct', ...
                'ChangedPixels','TotalPixels','EncTime1_s','EncTime2_s'};
        d = cell(0,12);
        for ii = 1:numel(REC.diff.rounds)
            d(end+1,:) = {'Recorded','not stated in log',REC.diff.rounds(ii),NaN,NaN,'not stated', ...
                REC.diff.npcr(ii),REC.diff.uaci(ii),REC.diff.changed(ii),REC.diff.total, ...
                REC.diff.t1(ii),REC.diff.t2(ii)}; %#ok<AGROW>
        end
        d = [d; st.live.diff];
        sets(end+1) = struct('name','NPCR_UACI','cols',{cols},'data',{d});
        % --- Q-power
        cols = {'Source','Image','n','Rounds','MSE','PSNR_dB','Entropy','HorizCorr','VertCorr','EncTime_s'};
        d = cell(0,10);
        for s = 1:3
            for k = 1:numel(REC.q.n)
                d(end+1,:) = {'Recorded',REC.q.names{s},REC.q.n(k),NaN,0,Inf, ...
                    REC.q.ent(s,k),REC.q.h(s,k),REC.q.v(s,k),REC.q.time(s,k)}; %#ok<AGROW>
            end
        end
        d = [d; st.live.q];
        sets(end+1) = struct('name','Q_Power','cols',{cols},'data',{d});
        % --- key sensitivity
        cols = {'Source','Image','Rounds','n','Key1','Key2','EncTime1_s','EncTime2_s', ...
                'NPCR_pct','UACI_pct','MSE_Key1','MSE_Key2','MSE_WrongKey'};
        d = cell(0,13);
        for ii = 1:3
            d(end+1,:) = {'Recorded',REC.key.names{ii},NaN,NaN,REC.key.key1,REC.key.key2, ...
                REC.key.t1(ii),REC.key.t2(ii),REC.key.npcr(ii),REC.key.uaci(ii), ...
                REC.key.mse1(ii),REC.key.mse2(ii),REC.key.wrong(ii)}; %#ok<AGROW>
        end
        d = [d; st.live.key];
        sets(end+1) = struct('name','Key_Sensitivity','cols',{cols},'data',{d});
    end

    function refreshConsolidated()
        sets = buildConsolidated();
        tbls = {tblCons1,tblCons2,tblCons3,tblCons4,tblCons5};
        for ii = 1:numel(sets)
            tbls{ii}.ColumnName = sets(ii).cols;
            tbls{ii}.Data = fmtCell(sets(ii).data);
        end
    end

    function onExportXlsx()
        [f,p] = uiputfile('*.xlsx','Export results','Fibonacci_Encryption_Results.xlsx');
        figure(fig);
        if isequal(f,0), return; end
        sets = buildConsolidated();
        target = fullfile(p,f);
        try
            if exist(target,'file') == 2, delete(target); end
            for ii = 1:numel(sets)
                T = cell2table(sets(ii).data,'VariableNames',sets(ii).cols);
                writetable(T,target,'Sheet',sets(ii).name);
            end
            setMsg(lblStatus7,['Exported to ' target],'ok');
        catch ME
            uialert(fig,['Excel export failed (' ME.message '). Use the CSV export instead.'],'Export failed');
        end
    end

    function onExportCsv()
        p = uigetdir(pwd,'Choose folder for CSV files');
        figure(fig);
        if isequal(p,0), return; end
        sets = buildConsolidated();
        try
            for ii = 1:numel(sets)
                T = cell2table(sets(ii).data,'VariableNames',sets(ii).cols);
                writetable(T,fullfile(p,['Fibonacci_Results_' sets(ii).name '.csv']));
            end
            setMsg(lblStatus7,['CSV files written to ' p],'ok');
        catch ME
            uialert(fig,['CSV export failed: ' ME.message],'Export failed');
        end
    end

end % ===================== end of main function =====================


%% ======================================================================
%  LOCAL (NON-NESTED) HELPER FUNCTIONS
%  ======================================================================

function checkDependencies()
    req = {'Encrypt','Decrypt','fibonacci_nn_qindex'};
    for ii = 1:numel(req)
        if exist(req{ii},'file') ~= 2
            error('Fibonacci_UI:missingFile', ...
                ['Required file %s.m was not found on the MATLAB path. Put it in the ' ...
                 'same folder as Fibonacci_Image_Encryption_UI.m.'],req{ii});
        end
    end
    if nargin('Encrypt') ~= 4 || nargout('Encrypt') ~= 2
        error('Fibonacci_UI:interface','Encrypt.m must have the form [I_enc,SS] = Encrypt(I,rounds,n,seed).');
    end
    if nargin('Decrypt') ~= 3 || nargout('Decrypt') ~= 1
        error('Fibonacci_UI:interface','Decrypt.m must have the form I_dec = Decrypt(I_enc,SS,n).');
    end
end

function place(h,r,c)
    h.Layout.Row = r;
    h.Layout.Column = c;
end

function h = mkLabel(parent,txt,varargin)
    h = uilabel(parent,'Text',txt,varargin{:});
    try, h.WordWrap = 'on'; catch, end %#ok<NOCOM>
end

function mkFlowSteps(parentGrid,steps,bg)
    for ii = 1:numel(steps)
        lb = mkLabel(parentGrid,steps{ii},'HorizontalAlignment','center', ...
            'BackgroundColor',[0.85 0.90 0.97],'FontColor',bg,'FontSize',11);
        place(lb,1,ii);
    end
end

function tbl = mkTableTab(tgrp,ttl)
    tb = uitab(tgrp,'Title',ttl);
    gg = uigridlayout(tb,[1 1]);
    tbl = uitable(gg,'RowName',{});
    place(tbl,1,1);
end

function setMsg(h,msg,kind)
    switch kind
        case 'ok',  h.FontColor = [0.00 0.50 0.15];
        case 'bad', h.FontColor = [0.75 0.10 0.10];
        otherwise,  h.FontColor = [0.09 0.20 0.38];
    end
    h.Text = msg;
    drawnow;
end

function resetAx(ax)
    try, legend(ax,'off'); catch, end %#ok<NOCOM>
    cla(ax);
    hold(ax,'on');
end

function blankAxes(ax,ttl)
    cla(ax);
    ax.XTick = [];  ax.YTick = [];
    title(ax,ttl);
    box(ax,'on');
end

function showImage(ax,I,ttl)
    cla(ax);
    imagesc(ax,I);
    colormap(ax,gray(256));
    ax.CLim = [0 255];
    axis(ax,'image');
    ax.XTick = [];  ax.YTick = [];
    title(ax,ttl);
end

function showHist(ax,counts,ttl,colr)
    resetAx(ax);
    bar(ax,0:255,counts,1,'FaceColor',colr,'EdgeColor','none');
    ax.XLim = [-1 256];
    ax.XTickMode = 'auto';  ax.YTickMode = 'auto';
    title(ax,ttl);  xlabel(ax,'Pixel intensity');  ylabel(ax,'Frequency');
    grid(ax,'on');
end

function I = readGray(fn)
    [A,map] = imread(fn);
    if ~isempty(map)
        A = uint8(round(255*ind2rgb(A,map)));
    end
    if size(A,3) >= 3
        A = A(:,:,1:3);
        if exist('rgb2gray','file') == 2
            A = rgb2gray(A);
        else
            A = uint8(round(0.2989*double(A(:,:,1)) + 0.5870*double(A(:,:,2)) + 0.1140*double(A(:,:,3))));
        end
    elseif size(A,3) == 2
        A = A(:,:,1);
    end
    if isa(A,'uint16')
        A = uint8(round(double(A)/257));
    elseif islogical(A)
        A = uint8(A)*255;
    elseif ~isa(A,'uint8')
        A = uint8(max(0,min(255,round(double(A)))));
    end
    I = A;
end

function [I,nm] = loadStandardImage(key,appDir)
    I = [];  nm = '';
    switch lower(key)
        case 'lena',    cand = {'lena_gray.png','lena.png'};
        case 'baboon',  cand = {'baboon.png'};
        case 'peppers', cand = {'peppers.png'};
        otherwise,      return;
    end
    dirs = {appDir,pwd};
    for a = 1:numel(dirs)
        for b = 1:numel(cand)
            f = fullfile(dirs{a},cand{b});
            if exist(f,'file') == 2
                I = readGray(f);
                nm = key;
                return;
            end
        end
    end
end

function r = analyzeHistogram(I,rounds,n,seed)
    % Same quantities as experiment_Histogram.m (formulas reconstructed:
    % entropy = -sum(p log2 p); chi-square = sum((h-MN/256)^2/(MN/256)).
    tic;  [E,SSk] = Encrypt(I,rounds,n,seed);  r.tEnc = toc;
    tic;  D = Decrypt(E,SSk,n);                r.tDec = toc;
    D = cropTo(D,SSk);
    r.mseDec = mseOf(I,D);
    r.cOrig = histCounts(I);
    r.cEnc  = histCounts(E);
    r.entO = computeEntropy(r.cOrig);
    r.entE = computeEntropy(r.cEnc);
    r.meanO = mean(double(I(:)));   r.stdO = std(double(I(:)));
    r.meanE = mean(double(E(:)));   r.stdE = std(double(E(:)));
    expected = numel(E)/256;
    r.chi = sum((r.cEnc - expected).^2/expected);
end

function c = histCounts(I)
    c = accumarray(double(I(:))+1,1,[256 1]);
end

function H = computeEntropy(c)
    p = c(:)/sum(c);
    p = p(p > 0);
    H = -sum(p.*log2(p));
end

function r = adjCorr(A,dirc)
    A = double(A);
    if strcmp(dirc,'h')
        x = A(:,1:end-1);  y = A(:,2:end);
    else
        x = A(1:end-1,:);  y = A(2:end,:);
    end
    x = x(:) - mean(x(:));
    y = y(:) - mean(y(:));
    den = sqrt(sum(x.^2)*sum(y.^2));
    if den == 0, r = 0; else, r = sum(x.*y)/den; end
end

function [np,ua,ch] = npcrUaci(C1,C2)
    a = double(C1(:));  b = double(C2(:));
    ch = sum(a ~= b);
    np = 100*ch/numel(a);
    ua = 100*mean(abs(a-b))/255;
end

function m = mseOf(A,B)
    m = mean((double(A(:)) - double(B(:))).^2);
end

function p = psnrOf(m)
    if m == 0, p = Inf; else, p = 10*log10(255^2/m); end
end

function D = cropTo(D,SSk)
    if iscell(SSk) && ~isempty(SSk) && isstruct(SSk{1}) && isfield(SSk{1},'originalSize')
        os = SSk{1}.originalSize;
        D = D(1:os(1),1:os(2));
    end
end

function idx = matchName(name,list)
    idx = 0;
    ln = lower(name);
    for ii = 1:numel(list)
        if ~isempty(strfind(ln,lower(list{ii}))) %#ok<STREMP>
            idx = ii;
            return;
        end
    end
end

function rows = upsert(rows,row,keyCols)
    for ii = 1:size(rows,1)
        same = true;
        for k = 1:numel(keyCols)
            if ~isequal(rows{ii,keyCols(k)},row{keyCols(k)})
                same = false;
                break;
            end
        end
        if same
            rows(ii,:) = row;
            return;
        end
    end
    if isempty(rows)
        rows = row;
    else
        rows(end+1,:) = row;
    end
end

function s = fmtNum(v)
    if isnan(v), s = 'n/a'; else, s = sprintf('%.8g',v); end
end

function out = fmtCell(c)
    out = c;
    for ii = 1:numel(c)
        v = c{ii};
        if isnumeric(v) && isscalar(v)
            out{ii} = fmtNum(v);
        end
    end
end

%% ======================================================================
%  RECORDED RESULTS  (transcribed from the logs supplied by the author)
%  ======================================================================
function R = getRecordedResults()
    R.names = {'Lena','Baboon','Peppers'};

    % main_fibonacci_nn.m  (parameters in that script: rounds=2, n=10, seed=12345)
    R.perfParams = [2 10 12345];
    R.perf.enc  = [4.015867 3.684826 3.759766];
    R.perf.dec  = [0.777507 0.719836 0.704002];
    R.perf.mse  = [0 0 0];
    R.perf.psnr = [Inf Inf Inf];

    % experiment_Histogram.m : [entO meanO stdO entE meanE stdE chi encTime decMSE]
    R.hist = [ ...
        7.445507 124.050461 47.853785 7.999032 127.697598 73.829428 352.048828 2.574941 0; ...
        7.357949 129.147018 42.301097 7.999247 127.650890 73.911609 273.779297 2.650061 0; ...
        7.571478 104.209869 57.403146 7.999042 127.784096 73.839257 348.259766 2.613250 0];

    % experiment_NPCR_UACI.m (image not stated in the log)
    R.diff.rounds  = 1:5;
    R.diff.npcr    = [99.619675 99.613953 99.602509 99.631882 99.607086];
    R.diff.uaci    = [33.454101 33.516071 33.413672 33.530541 33.451209];
    R.diff.changed = [261147 261132 261102 261179 261114];
    R.diff.total   = 262144;
    R.diff.t1      = [2.681310 4.335316 6.457002 8.194112 8.978103];
    R.diff.t2      = [2.352422 4.429991 5.999333 8.860102 6.035614];

    % experiment_Qpower.m  (log order: Lena, Peppers, Baboon)
    R.q.names = {'Lena','Peppers','Baboon'};
    R.q.n     = [1 2 3 5 10 15 20];
    R.q.ent = [ ...
        7.999415 7.999234 7.999220 7.999355 7.999032 7.999278 7.999126; ...
        7.999278 7.999249 7.999192 7.999318 7.999042 7.999215 7.998377; ...
        7.999394 7.999178 7.999257 7.999193 7.999247 7.999347 7.999123];
    R.q.h = [ ...
        -0.00072154 0.0032865 0.0028332 -0.0015051 -0.003011 0.0013882 0.00012473; ...
         0.0011058 0.00065375 -0.0030409 0.001663 0.00041049 -0.0018056 -0.0018055; ...
        -0.00022946 0.00053525 0.0018772 0.0014001 -0.0015957 0.0013102 -0.00011841];
    R.q.v = [ ...
        -0.00083553 0.00043755 -0.00047202 0.00070804 -3.1897e-06 -0.0015391 0.0041516; ...
         0.00024205 -0.0015298 0.0038355 -0.00066881 -0.0010117 9.6997e-06 -0.00025555; ...
         0.00024251 -0.0010798 -0.0014432 -0.00015253 -0.0027076 0.0012909 -0.0011392];
    R.q.time = [ ...
        11.580952 10.853329 10.906944 10.901465 11.083882 11.027832 11.317069; ...
        21.739592 11.112140 11.011129 10.873089 11.008044 11.297291 11.217905; ...
         7.949725  8.967389  9.304605  9.178524  9.575247  9.437373  8.990492];

    % experiment_key_sensitivity.m (log order: Lena, Baboon, Peppers)
    R.key.names = {'Lena','Baboon','Peppers'};
    R.key.key1 = 12345;
    R.key.key2 = 12344;
    R.key.t1    = [4.765942 4.421879 4.387645];
    R.key.t2    = [3.992958 4.708888 4.456903];
    R.key.npcr  = [99.589157 99.620056 99.612045];
    R.key.uaci  = [33.474923 33.465902 33.405174];
    R.key.mse1  = [0 0 0];
    R.key.mse2  = [0 0 0];
    R.key.wrong = [7778.0120315552 7251.0290985107 9317.7923431396];
end