**File:- main\_fibonacci\_nn.m**

Image size: 512 x 512

FIBONACCI NEURAL NETWORK RESULTS

Encryption time: 4.015867 seconds

Decryption time: 0.777507 seconds

MSE: 0.0000000000

PSNR: Inf



png-main\_fibonacci\_lenagray.png



Image size: 512 x 512

FIBONACCI NEURAL NETWORK RESULTS

Encryption time: 3.684826 seconds

Decryption time: 0.719836 seconds

MSE: 0.0000000000

PSNR: Inf



png-main\_fibonacci\_baboon.png



Image size: 512 x 512

FIBONACCI NEURAL NETWORK RESULTS

Encryption time: 3.759766 seconds

Decryption time: 0.704002 seconds

MSE: 0.0000000000

PSNR: Inf



png-main\_fibonacci\_peppers.png





**File:-experiment\_NPCR\_UACI.m**

Image size: 512 x 512



============================================

&#x20;      NPCR AND UACI EXPERIMENT

============================================



\-----------------------------

Rounds = 1

\-----------------------------

Changed pixels = 261147

Total pixels   = 262144

NPCR           = 99.619675 %

UACI           = 33.454101 %

Encryption time (Image 1) = 2.681310 seconds

Encryption time (Image 2) = 2.352422 seconds



\-----------------------------

Rounds = 2

\-----------------------------

Changed pixels = 261132

Total pixels   = 262144

NPCR           = 99.613953 %

UACI           = 33.516071 %

Encryption time (Image 1) = 4.335316 seconds

Encryption time (Image 2) = 4.429991 seconds



\-----------------------------

Rounds = 3

\-----------------------------

Changed pixels = 261102

Total pixels   = 262144

NPCR           = 99.602509 %

UACI           = 33.413672 %

Encryption time (Image 1) = 6.457002 seconds

Encryption time (Image 2) = 5.999333 seconds



\-----------------------------

Rounds = 4

\-----------------------------

Changed pixels = 261179

Total pixels   = 262144

NPCR           = 99.631882 %

UACI           = 33.530541 %

Encryption time (Image 1) = 8.194112 seconds

Encryption time (Image 2) = 8.860102 seconds



\-----------------------------

Rounds = 5

\-----------------------------

Changed pixels = 261114

Total pixels   = 262144

NPCR           = 99.607086 %

UACI           = 33.451209 %

Encryption time (Image 1) = 8.978103 seconds

Encryption time (Image 2) = 6.035614 seconds





============================================

&#x20;            FINAL RESULTS

============================================

&#x20;   Rounds     NPCR      UACI     EncryptionTime1    EncryptionTime2

&#x20;   \_\_\_\_\_\_    \_\_\_\_\_\_    \_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_



&#x20;     1        99.62    33.454        2.6813             2.3524

&#x20;     2       99.614    33.516        4.3353               4.43

&#x20;     3       99.603    33.414         6.457             5.9993

&#x20;     4       99.632    33.531        8.1941             8.8601

&#x20;     5       99.607    33.451        8.9781             6.0356



graphs:- UACI versus no. of rounds, NPCR versus no. of rounds





**File:- experiment\_Histogram.m**

============================================
HISTOGRAM ANALYSIS RESULTS

ORIGINAL IMAGE
Entropy              = 7.445507 bits
Mean Intensity       = 124.050461
Standard Deviation   = 47.853785

ENCRYPTED IMAGE
Entropy              = 7.999032 bits
Mean Intensity       = 127.697598
Standard Deviation   = 73.829428
Chi-square           = 352.048828

DECRYPTED IMAGE
Entropy              = 7.445507 bits
Mean Intensity       = 124.050461
Standard Deviation   = 47.853785

ENCRYPTION TIME = 2.574941 seconds

============================================
DECRYPTION VERIFICATION

MSE = 0.0000000000
Decryption Successful: Images Match Exactly.



graphs:- Histogram analysis lena.png





============================================

&#x20;      HISTOGRAM ANALYSIS RESULTS

============================================



ORIGINAL IMAGE

Entropy              = 7.357949 bits

Mean Intensity       = 129.147018

Standard Deviation   = 42.301097



ENCRYPTED IMAGE

Entropy              = 7.999247 bits

Mean Intensity       = 127.650890

Standard Deviation   = 73.911609

Chi-square           = 273.779297



DECRYPTED IMAGE

Entropy              = 7.357949 bits

Mean Intensity       = 129.147018

Standard Deviation   = 42.301097



ENCRYPTION TIME = 2.650061 seconds



============================================

&#x20;      DECRYPTION VERIFICATION

============================================

MSE = 0.0000000000

Decryption Successful: Images Match Exactly.

============================================

graphs:- Histogram analysis baboon.png







============================================

&#x20;      HISTOGRAM ANALYSIS RESULTS

============================================



ORIGINAL IMAGE

Entropy              = 7.571478 bits

Mean Intensity       = 104.209869

Standard Deviation   = 57.403146



ENCRYPTED IMAGE

Entropy              = 7.999042 bits

Mean Intensity       = 127.784096

Standard Deviation   = 73.839257

Chi-square           = 348.259766



DECRYPTED IMAGE

Entropy              = 7.571478 bits

Mean Intensity       = 104.209869

Standard Deviation   = 57.403146



ENCRYPTION TIME = 2.613250 seconds



============================================

&#x20;      DECRYPTION VERIFICATION

============================================

MSE = 0.0000000000

Decryption Successful: Images Match Exactly.

============================================

graphs:- Histogram analysis peppers.png



**File:- experiment\_Qpower.m**





============================================

&#x20;      FIBONACCI Q^n EXPERIMENT

============================================



\-----------------------------

Q POWER: n = 1

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999415

Horizontal Correlation = -0.000722

Vertical Correlation   = -0.000836

Encryption Time        = 11.580952 seconds



\-----------------------------

Q POWER: n = 2

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999234

Horizontal Correlation = 0.003287

Vertical Correlation   = 0.000438

Encryption Time        = 10.853329 seconds



\-----------------------------

Q POWER: n = 3

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999220

Horizontal Correlation = 0.002833

Vertical Correlation   = -0.000472

Encryption Time        = 10.906944 seconds



\-----------------------------

Q POWER: n = 5

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999355

Horizontal Correlation = -0.001505

Vertical Correlation   = 0.000708

Encryption Time        = 10.901465 seconds



\-----------------------------

Q POWER: n = 10

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999032

Horizontal Correlation = -0.003011

Vertical Correlation   = -0.000003

Encryption Time        = 11.083882 seconds



\-----------------------------

Q POWER: n = 15

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999278

Horizontal Correlation = 0.001388

Vertical Correlation   = -0.001539

Encryption Time        = 11.027832 seconds



\-----------------------------

Q POWER: n = 20

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999126

Horizontal Correlation = 0.000125

Vertical Correlation   = 0.004152

Encryption Time        = 11.317069 seconds





============================================

&#x20;            FINAL RESULTS

============================================

&#x20;   n     MSE    PSNR    Entropy    HorizontalCorrelation    VerticalCorrelation    EncryptionTime

&#x20;   \_\_    \_\_\_    \_\_\_\_    \_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_



&#x20;    1     0     Inf     7.9994          -0.00072154             -0.00083553            11.581    

&#x20;    2     0     Inf     7.9992            0.0032865              0.00043755            10.853    

&#x20;    3     0     Inf     7.9992            0.0028332             -0.00047202            10.907    

&#x20;    5     0     Inf     7.9994           -0.0015051              0.00070804            10.901    

&#x20;   10     0     Inf      7.999            -0.003011             -3.1897e-06            11.084    

&#x20;   15     0     Inf     7.9993            0.0013882              -0.0015391            11.028    

&#x20;   20     0     Inf     7.9991           0.00012473               0.0041516            11.317    



This is for lena\_gray.png





============================================

&#x20;      FIBONACCI Q^n EXPERIMENT

============================================



\-----------------------------

Q POWER: n = 1

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999278

Horizontal Correlation = 0.001106

Vertical Correlation   = 0.000242

Encryption Time        = 21.739592 seconds



\-----------------------------

Q POWER: n = 2

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999249

Horizontal Correlation = 0.000654

Vertical Correlation   = -0.001530

Encryption Time        = 11.112140 seconds



\-----------------------------

Q POWER: n = 3

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999192

Horizontal Correlation = -0.003041

Vertical Correlation   = 0.003836

Encryption Time        = 11.011129 seconds



\-----------------------------

Q POWER: n = 5

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999318

Horizontal Correlation = 0.001663

Vertical Correlation   = -0.000669

Encryption Time        = 10.873089 seconds



\-----------------------------

Q POWER: n = 10

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999042

Horizontal Correlation = 0.000410

Vertical Correlation   = -0.001012

Encryption Time        = 11.008044 seconds



\-----------------------------

Q POWER: n = 15

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999215

Horizontal Correlation = -0.001806

Vertical Correlation   = 0.000010

Encryption Time        = 11.297291 seconds



\-----------------------------

Q POWER: n = 20

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.998377

Horizontal Correlation = -0.001805

Vertical Correlation   = -0.000256

Encryption Time        = 11.217905 seconds





============================================

&#x20;            FINAL RESULTS

============================================

&#x20;   n     MSE    PSNR    Entropy    HorizontalCorrelation    VerticalCorrelation    EncryptionTime

&#x20;   \_\_    \_\_\_    \_\_\_\_    \_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_



&#x20;    1     0     Inf     7.9993           0.0011058               0.00024205             21.74    

&#x20;    2     0     Inf     7.9992          0.00065375               -0.0015298            11.112    

&#x20;    3     0     Inf     7.9992          -0.0030409                0.0038355            11.011    

&#x20;    5     0     Inf     7.9993            0.001663              -0.00066881            10.873    

&#x20;   10     0     Inf      7.999          0.00041049               -0.0010117            11.008    

&#x20;   15     0     Inf     7.9992          -0.0018056               9.6997e-06            11.297    

&#x20;   20     0     Inf     7.9984          -0.0018055              -0.00025555            11.218    

This is for peppers.png



============================================

&#x20;      FIBONACCI Q^n EXPERIMENT

============================================



\-----------------------------

Q POWER: n = 1

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999394

Horizontal Correlation = -0.000229

Vertical Correlation   = 0.000243

Encryption Time        = 7.949725 seconds



\-----------------------------

Q POWER: n = 2

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999178

Horizontal Correlation = 0.000535

Vertical Correlation   = -0.001080

Encryption Time        = 8.967389 seconds



\-----------------------------

Q POWER: n = 3

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999257

Horizontal Correlation = 0.001877

Vertical Correlation   = -0.001443

Encryption Time        = 9.304605 seconds



\-----------------------------

Q POWER: n = 5

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999193

Horizontal Correlation = 0.001400

Vertical Correlation   = -0.000153

Encryption Time        = 9.178524 seconds



\-----------------------------

Q POWER: n = 10

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999247

Horizontal Correlation = -0.001596

Vertical Correlation   = -0.002708

Encryption Time        = 9.575247 seconds



\-----------------------------

Q POWER: n = 15

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999347

Horizontal Correlation = 0.001310

Vertical Correlation   = 0.001291

Encryption Time        = 9.437373 seconds



\-----------------------------

Q POWER: n = 20

\-----------------------------

Encrypted image size   = 512 x 512

Decrypted image size   = 512 x 512

MSE                    = 0.000000

PSNR                   = Inf

Entropy                = 7.999123

Horizontal Correlation = -0.000118

Vertical Correlation   = -0.001139

Encryption Time        = 8.990492 seconds





============================================

&#x20;            FINAL RESULTS

============================================

&#x20;   n     MSE    PSNR    Entropy    HorizontalCorrelation    VerticalCorrelation    EncryptionTime

&#x20;   \_\_    \_\_\_    \_\_\_\_    \_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_    \_\_\_\_\_\_\_\_\_\_\_\_\_\_



&#x20;    1     0     Inf     7.9994          -0.00022946              0.00024251            7.9497    

&#x20;    2     0     Inf     7.9992           0.00053525              -0.0010798            8.9674    

&#x20;    3     0     Inf     7.9993            0.0018772              -0.0014432            9.3046    

&#x20;    5     0     Inf     7.9992            0.0014001             -0.00015253            9.1785    

&#x20;   10     0     Inf     7.9992           -0.0015957              -0.0027076            9.5752    

&#x20;   15     0     Inf     7.9993            0.0013102               0.0012909            9.4374    

&#x20;   20     0     Inf     7.9991          -0.00011841              -0.0011392            8.9905    

This is for baboon.png



**File:- experiment\_key\_sensitivity.m**


KEY SENSITIVITY EXPERIMENT

Key 1 = 12345

Key 2 = 12344



KEY SENSITIVITY RESULTS

Encryption time, key 1: 4.765942 seconds

Encryption time, key 2: 3.992958 seconds



Ciphertext comparison:

NPCR = 99.589157 %

UACI = 33.474923 %



Correct-key decryption:

MSE with key 1 = 0.0000000000

MSE with key 2 = 0.0000000000



Wrong-key decryption:

Wrong-key MSE = 7778.0120315552



png:- lena\_key\_sensitivity

KEY SENSITIVITY EXPERIMENT

Key 1 = 12345

Key 2 = 12344



KEY SENSITIVITY RESULTS

Encryption time, key 1: 4.421879 seconds

Encryption time, key 2: 4.708888 seconds



Ciphertext comparison:

NPCR = 99.620056 %

UACI = 33.465902 %



Correct-key decryption:

MSE with key 1 = 0.0000000000

MSE with key 2 = 0.0000000000



Wrong-key decryption:

Wrong-key MSE = 7251.0290985107



png:- baboon\_key\_sensitivity.png


KEY SENSITIVITY EXPERIMENT

Key 1 = 12345

Key 2 = 12344



KEY SENSITIVITY RESULTS

Encryption time, key 1: 4.387645 seconds

Encryption time, key 2: 4.456903 seconds



Ciphertext comparison:

NPCR = 99.612045 %

UACI = 33.405174 %



Correct-key decryption:

MSE with key 1 = 0.0000000000

MSE with key 2 = 0.0000000000



Wrong-key decryption:

Wrong-key MSE = 9317.7923431396



png:- peppers\_key\_sensitivy.png





