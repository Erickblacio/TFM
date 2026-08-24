%% Variables
clear
clc
% Dtos vuelo
dens = 0.4127;              %[kg/m3] 0.582333
a = 299.466;                %[m/s]
V = 103.833;                %[m/s] 79.792
Mach = V/a;                 %[]
g = 9.81;                   %[m/s2]

% Dtos avion
m = 9700;                   %[kg]
m_f = 4344;                 %[kg]
W = m*g;                    %[N]
S = 46.142;                 %[m2]
b = 30;                     %[m]
AR = b^2/S;                 %[] Alargamiento
c = 1.654;                  %[m]
a_w = 6.1888;               %[]
Inrc_x = 168399;            %[kgm2]
Inrc_y = 87490;             %[kgm2]
Inrc_z = 245308;            %[kgm2]
Jnrc_xz = 11427;            %[kgm2]
eta_t = 0.9;                %[] Eficiencia aerodinamica de la cola
a_t = 6.057;                %[] Pendiente coef. sustentación de la cola
S_t = 8.049;                %[m2]
l_t = 9.4710;               %[m]
der_eps_alp = 2*a_w/(pi*AR);%[] Deflexion de estela
V_t = S_t*l_t/(S*c);        %[] Velocidad aerodinamica en la cola

%Dtos avion adimensionales
W_adim = W/((1/2)*dens*V^2*S);                     %[]
mu_long = m/(dens*S*(c/2));                        %[]
Inrc_x_adim_long = Inrc_x/(dens*S*(c/2)^3);        %[]
Inrc_y_adim_long = Inrc_y/(dens*S*(c/2)^3);        %[]
Inrc_z_adim_long = Inrc_z/(dens*S*(c/2)^3);        %[]
Jnrc_xz_adim_long = Jnrc_xz/(dens*S*(c/2)^3);      %[]

mu_lat = m/(dens*S*(b/2));                        %[]
Inrc_x_adim_lat = Inrc_x/(dens*S*(b/2)^3);        %[]
Inrc_y_adim_lat = Inrc_y/(dens*S*(b/2)^3);        %[]
Inrc_z_adim_lat = Inrc_z/(dens*S*(b/2)^3);        %[]
Jnrc_xz_adim_lat = Jnrc_xz/(dens*S*(b/2)^3);      %[]

%Condiciones de estabilidad
theta_s = 0;                                        %[]
u_s = V;                                            %[]
C_z_s = -(m*g*cos(theta_s))/((1/2)*dens*(u_s^2)*S); %[]
C_x_s = -C_z_s*tan(theta_s);                        %[]

%Derivadas de estabilidad longitudinales
C_x_u_adim = -0.0896955;        %Fuerzas en X - u
C_z_u_adim = 0.00649928;        %Fuerzas en Z - u
C_m_u_adim = -6.99478e-10;      %Momento m - u

C_x_alph = 0.325941;            %Fuerzas en X - alpha
C_z_alph = -6.13839;            %Fuerzas en Z - alpha
C_m_alph = -0.944318;            %Momento m - alpha

C_x_q_adim = -1.85076;           %Fuerzas en X - q
C_z_q_adim = -9.82002;           %Fuerzas en Z - q
C_m_q_adim = -21.6105;          %Momento m - q

C_x_alph_der_adim = 0;          %Fuerzas en X - alpha_der
C_z_alph_der_adim = -2*eta_t*a_t*V_t*der_eps_alp;   %Fuerzas en Z - alpha_der
C_m_alph_der_adim = -2*eta_t*a_t*V_t*der_eps_alp*(l_t/c);   %Momento m - alpha_der

fprintf('CZs = %2.5f       CXs = %2.5f       CZ_alpha_der = %2.5f       Cm_alpha_der = %2.5f\n\n', C_z_s, C_x_s, C_z_alph_der_adim, C_m_alph_der_adim)

%Derivadas de estabilidad lateral-direccionales
C_y_beta = -0.25991;           %Fuerzas en Y - beta
C_l_beta = -0.0293988;          %Momento l - beta
C_n_beta = 0.0358739;           %Momento n - beta

C_y_p_adim = 0.011126;        %Fuerzas en Y - p
C_l_p_adim = -0.540511;         %Momento l - p
C_n_p_adim = 0.0125136;        %Momento n - p

C_y_r_adim = 0.114399;          %Fuerzas en Y - r
C_l_r_adim = -0.00632826;       %Momento l - r
C_n_r_adim = -0.0166966;        %Momento n - r

%Derivadas de estabilidad control

C_x_delta_a = -0.000207567;     %Fuerzas en X - Aleron - 0
C_y_delta_a = 0.00136674;       %Fuerzas en Y - Aleron
C_z_delta_a = 2.41284e-05;      %Fuerzas en Z - Aleron - 0
C_l_delta_a = 0.0789592;        %Momento l - Aleron
C_m_delta_a = -7.9127e-07;     %Momento m - Aleron - 0
C_n_delta_a = -0.0103712;      %Momento n - Aleron

C_x_delta_e = -0.0106811;       %Fuerzas en X - Elevator
C_y_delta_e = 5.18039e-07;      %Fuerzas en Y - Elevator - 0
C_z_delta_e = -0.215223;        %Fuerzas en Z - Elevator
C_l_delta_e = 4.98573e-08;      %Momento l - Elevator - 0
C_m_delta_e = -0.825727;        %Momento m - Elevator
C_n_delta_e = -2.10986e-08;     %Momento n - Elevator - 0

C_x_delta_r = -7.0457e-06;     %Fuerzas en X - Rudder - 0
C_y_delta_r = 0.0572622;        %Fuerzas en Y - Rudder
C_z_delta_r = 6.51648e-06;      %Fuerzas en Z - Rudder - 0
C_l_delta_r = 0.00330188;       %Momento l - Rudder
C_m_delta_r = 2.79119e-05;      %Momento m - Rudder - 0
C_n_delta_r = -0.0123295;       %Momento n - Rudder


%% Tiempo de vuelo máximo con angulo de ataque constante
CL = [-1.125528
-1.023544
-0.9204307
-0.8162811
-0.711191
-0.6052578
-0.4985812
-0.3912626
-0.2834049
-0.1751124
-0.06649032
0.04235512
0.1513171
0.2602885
0.3691618
0.4778299
0.5861858
0.6941231
0.8015362
0.9083204
1.014373
1.119591
1.223874
1.327126
1.429248
1.530148
1.629735
1.727919
1.824615];    %Coeficientes de Sustentación (Flow5) []

CD = [0.1077089
0.09237626
0.07833007
0.06552301
0.05405989
0.04393401
0.03519008
0.02784864
0.02193197
0.01744964
0.01441358
0.01282171
0.01267363
0.01396296
0.01668248
0.02082856
0.02635023
0.03319195
0.04148565
0.05133063
0.06285431
0.07614224
0.09096985
0.1070844
0.1243369
0.1427914
0.1627462
0.1844491
0.2097847];    %Coeficientes de Resistencia (Flow5) []

p = polyfit(CL,CD,2);   %Aproximacion de los coeficientes de la polar

k = p(1);
cd_min = p(3)-(p(2)^2)/(4*p(1));
cl_d_min = -p(2)/(2*p(1));
VB_i = sqrt(2*W/(dens*S))*nthroot(k/cd_min,4);    %Velocidad base inicial [m/s]

E_m = max(CL./CD);  %Eficiencia maxima (Sacada de Flow5) []
zeta = m_f/m;       %Relacion de peso del combustible y peso inicila total
cp = 0.292;         %Consumo específico de los motores [kg/kWh]
eta_p = 0.85;       %Eficiencia de la hélice []

t_max = (1000*eta_p/g)*(E_m/cp/VB_i)*(3^(3/4))*((1/(sqrt(1-zeta)))-1);
%Autonomía máxima de vuelo

V_i = VB_i/nthroot(3,4);        %Velocidad inicial [m/s]
V_f = V_i*sqrt((m-m_f)/m);      %Velocidad final (Sin combustible) [m/s]

fprintf('CD = %2.5f + %2.5f(CL - %2.5f)^2\n\n', cd_min, k, abs(cl_d_min))
fprintf('Eficiencia máxima = %2.2f\nVelocidad base = %2.2f [m/s] %2.2f [km/h]\nCD_min = %2.5f       k = %2.5f\n', E_m, VB_i, VB_i*3.6, cd_min, k)
fprintf('Tiempo maximo de vuelo = %2.2f [horas]\nVelocidad inicial = %2.2f [m/s] %2.2f [km/h]\nVelocidad final = %2.2f [m/s] %2.2f [km/h]\n\n', t_max, V_i, V_i*3.6, V_f, V_f*3.6)

%% Ecuacion de estado longitudinal

F11_long = (C_x_u_adim - 2*C_z_s*tan(theta_s))/(2*mu_long);
F12_long = C_x_alph/(2*mu_long);
F13_long = 0;
F14_long = C_z_s/(2*mu_long);

F21_long = (C_z_u_adim + 2*C_z_s)/(2*mu_long - C_z_alph_der_adim);
F22_long = C_z_alph/(2*mu_long - C_z_alph_der_adim);
F23_long = (2*mu_long + C_z_q_adim)/(2*mu_long - C_z_alph_der_adim);
F24_long = (C_z_s*tan(theta_s))/(2*mu_long - C_z_alph_der_adim);

F31_long = (C_m_u_adim/Inrc_y_adim_long) + ((C_m_alph_der_adim/Inrc_y_adim_long)*((C_z_u_adim + 2*C_z_s)/(2*mu_long - C_z_alph_der_adim)));
F32_long = (C_m_alph/Inrc_y_adim_long) + ((C_m_alph_der_adim/Inrc_y_adim_long)*(C_z_alph/(2*mu_long - C_z_alph_der_adim)));
F33_long = (C_m_q_adim/Inrc_y_adim_long) + ((C_m_alph_der_adim/Inrc_y_adim_long)*(2*mu_long + C_z_q_adim)/(2*mu_long - C_z_alph_der_adim));
F34_long = (C_m_alph_der_adim/Inrc_y_adim_long)*((C_z_s*tan(theta_s))/(2*mu_long - C_z_alph_der_adim));

F41_long = 0;
F42_long = 0;
F43_long = 1;
F44_long = 0;

F_LONGITU = [F11_long F12_long F13_long F14_long;
    F21_long F22_long F23_long F24_long;
    F31_long F32_long F33_long F34_long;
    F41_long F42_long F43_long F44_long];                   
%Matriz del sistema longitudinal

fprintf('La matriz del sistema longitudinal es:\n')
disp(round(vpa(F_LONGITU,7),7))

B11_long = (-C_x_delta_e)/(2*mu_long);
B21_long = (C_z_delta_e)/(2*mu_long - C_z_alph_der_adim);
B31_long = (C_m_delta_e/Inrc_y_adim_long) + (C_m_alph_der_adim*(C_z_delta_e/(2*mu_long - C_z_alph_der_adim)));
B41_long = 0;

B_LONGITU = [B11_long; B21_long; B31_long; B41_long];       
%Matriz de control longitudinal

fprintf('La matriz de control longitudinal es:\n')
disp(round(vpa(B_LONGITU,7),7))

autoval_ec_estado_long = eig(F_LONGITU);
fprintf('Los autovalores longitudinales resultantes son:\n')
disp(round(vpa(autoval_ec_estado_long,8),8))


%% Ecuacion de estado lateral-direccional

F11_lat = C_y_beta/(2*mu_lat);
F12_lat = - C_y_p_adim/(2*mu_lat);
F13_lat = - (2*mu_lat - C_y_r_adim)/(2*mu_lat);
F14_lat = - C_z_s/(2*mu_lat);

F21_lat = (C_l_beta*Inrc_z_adim_lat + C_n_beta*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
F22_lat = (C_l_p_adim*Inrc_z_adim_lat + C_n_p_adim*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
F23_lat = (C_l_r_adim*Inrc_z_adim_lat + C_n_r_adim*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
F24_lat = 0;

F31_lat = (C_n_beta*Inrc_x_adim_lat + C_l_beta*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
F32_lat = (C_n_p_adim*Inrc_x_adim_lat + C_l_p_adim*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
F33_lat = (C_n_r_adim*Inrc_x_adim_lat + C_l_r_adim*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
F34_lat = 0;

F41_lat = 0;
F42_lat = 1;
F43_lat = tan(theta_s);
F44_lat = 0;

F_LAT = [F11_lat F12_lat F13_lat F14_lat;
    F21_lat F22_lat F23_lat F24_lat;
    F31_lat F32_lat F33_lat F34_lat;
    F41_lat F42_lat F43_lat F44_lat];               
%Matriz del sistema lateral-direccional

fprintf('La matriz del sistema lateral-direccional es:\n')
disp(round(vpa(F_LAT,7),7))

B11_lat = 0;
B12_lat = C_y_delta_r/(2*mu_lat);

B21_lat = (C_l_delta_a*Inrc_z_adim_lat + C_n_delta_a*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
B22_lat = (C_l_delta_r*Inrc_z_adim_lat + C_n_delta_r*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);

B31_lat = (C_n_delta_a*Inrc_x_adim_lat + C_l_delta_a*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);
B32_lat = (C_n_delta_r*Inrc_x_adim_lat + C_l_delta_r*Jnrc_xz_adim_lat)/(Inrc_x_adim_lat*Inrc_z_adim_lat - Jnrc_xz_adim_lat^2);

B41_lat = 0;
B42_lat = 0;

B_LAT = [B11_lat B12_lat;
    B21_lat B22_lat;
    B31_lat B32_lat;
    B41_lat B42_lat];
%Matriz de control lateral-direccional

fprintf('La matriz de control lateral-direccional es:\n')
disp(round(vpa(B_LAT,7),7))

autoval_ec_estado_lat = eig(F_LAT);
fprintf('Los autovalores lateral-direccionales resultantes son:\n')
disp(round(vpa(autoval_ec_estado_lat,8),8))



%% Ecuacion caracteristica longitudinal

syms lambda_adim

D11_long = 2*mu_long*lambda_adim - C_x_u_adim;
D12_long = -C_x_alph;
D13_long = -C_z_s;

D21_long = -(C_z_u_adim + 2*C_z_s);
D22_long = (2*mu_long - C_z_alph_der_adim)*lambda_adim - C_z_alph;
D23_long = -(2*mu_long + C_z_q_adim)*lambda_adim;

D31_long = -C_m_u_adim;
D32_long = -(C_m_alph_der_adim*lambda_adim + C_m_alph);
D33_long = Inrc_y_adim_long*lambda_adim^2 - C_m_q_adim*lambda_adim;

Matriz_carac_long = [D11_long D12_long D13_long;
    D21_long D22_long D23_long;
    D31_long D32_long D33_long];                         
%Matriz caracteristica longitudinal

Ec_carac_long = det(Matriz_carac_long);               
%Ecuacion caracteristica longitudinal

coeff_Det_carac_long = fliplr(coeffs(Ec_carac_long));   
%Raices de la ecuacion caracteristica del modo longitudinal

fprintf('Las raices de la ecuacion caracteristica del modo longitudinal son:\n')
disp(round(coeff_Det_carac_long,5))

%% Tiempos propios longitudinales

autoval_long = roots(coeff_Det_carac_long);
%Autovalores de la ecuacion caracteristica longitudinal

fprintf('Los autovalores de la ecuacion caracteristica del modo longitudinal son:\n')
disp(round(autoval_long,8))

autoval_long_dim = autoval_long/(c/(2*u_s));

fprintf('Los autovalores dimensionales del modo longitudinal son:\n')
disp(round(autoval_long_dim,8))

t_mitad_1_long = - log(2)/real(autoval_long_dim(1));          
%Tiempo mitad adimensional dado por los autovalores 1,2
T_osc_1_long = 2*pi()/abs(imag(autoval_long_dim(1)));           
%Tiempo oscilatorio adimensional dado por los autovalores 1,2
w_nat_1_long = sqrt(real(autoval_long_dim(1))^2 + abs(imag(autoval_long_dim(1)))^2);   
%Frecuancia natural adimensional dada por los autovalores 1,2
amrtg_1_long = - real(autoval_long_dim(1))/sqrt(real(autoval_long_dim(1))^2 + abs(imag(autoval_long_dim(1)))^2); 
%Amortiguamiento dado por los autovalores 1,2

fprintf('Los tiempos propios de los autovalores 1 y 2 correpondientes al modo de Corto Periodo son:\n')
fprintf('Tiempo medio 1/2 = %f [s]\nTiempo oscilatorio = %f [s]\nFrecuencia natural = %f [rad/s]\nAmortiguamiento = %f \nCAP = %f\n\n', t_mitad_1_long, T_osc_1_long, w_nat_1_long, amrtg_1_long, (w_nat_1_long^2)/(C_z_alph/C_z_s))

t_mitad_2_long = - log(2)/real(autoval_long_dim(3));                                                
%Tiempo mitad adimensional dado por los autovalores 3,4
T_osc_2_long = 2*pi()/abs(imag(autoval_long_dim(3)));                                 
%Tiempo oscilatorio adimensional dado por los autovalores 3,4
w_nat_2_long = sqrt(real(autoval_long_dim(3))^2 + abs(imag(autoval_long_dim(3)))^2);          
%Frecuancia natural adimensional dada por los autovalores 3,4
amrtg_2_long = - real(autoval_long_dim(3))/sqrt(real(autoval_long_dim(3))^2 + abs(imag(autoval_long_dim(3)))^2);  
%Amortiguamiento dado por los autovalores 3,4

fprintf('Los tiempos propios de los autovalores 3 y 4 correpondientes al modo Fugoide son:\n')
fprintf('Tiempo medio 1/2 = %f [s]\nTiempo oscilatorio = %f [s]\nFrecuencia natural = %f [rad/s]\nAmortiguamiento = %f \n\n', t_mitad_2_long, T_osc_2_long, w_nat_2_long, amrtg_2_long)

%% Modos propios longitudinales

M = [D11_long D12_long;
    D21_long D22_long];

N = [-D13_long;
    -D23_long];

f_1(lambda_adim) = M;
f_2(lambda_adim) = N;

A = f_1(autoval_long(1));
B = f_2(autoval_long(1));

Sol_1 = linsolve(A,B);


u_theta_1 = Sol_1(1);             %Solucion u_1/theta_1

abs_u_theta_1 = abs(Sol_1(1));    %Solucion |u_1|/theta_1

alp_theta_1 = Sol_1(2);           %Solucion alp_1/theta_1

abs_alp_theta_1 = abs(Sol_1(2));  %Solucion |alp_1|/theta_1

Ang_1_long = round(angle(Sol_1)*180/pi,2);
%Angulos de u_1/theta_1 y alp_1/theta_1

fprintf('Los autovectores correpondientes al modo de Corto periodo son:\n')
fprintf('u_1/theta_1 = %s \n', num2str(double(u_theta_1)))
fprintf('|u_1|/theta_1 = %f \n',  abs_u_theta_1)
fprintf('alp_1/theta_1 = %s \n', num2str(double(alp_theta_1)))
fprintf('|alp_1|/theta_1 = %f\n', abs_alp_theta_1)
fprintf('phi_u_1 = %f [Deg]\nphi_alp_1 = %f [Deg]\n\n', Ang_1_long(1), Ang_1_long(2))

figure                            %Grafica de las soluciones
quiver(0,0,real(u_theta_1), imag(u_theta_1), LineWidth=2, Color="r")
hold on
quiver(0,0,real(alp_theta_1), imag(alp_theta_1), LineWidth=2, Color="b")
hold on
quiver(0,0,1,0, LineWidth=2, Color="k")
hold off
legend('u_1/\theta_1','\alpha_1/\theta_1','\theta_1')
axis equal
grid on
xlabel("Real")
ylabel("Imaginario")
title('Modo Corto Periodo')

A = f_1(autoval_long(3));
B = f_2(autoval_long(3));

Sol_3 = linsolve(A,B);


u_theta_3 = Sol_3(1);             %Solucion u_3/theta_3

abs_u_theta_3 = abs(Sol_3(1));    %Solucion |u_3|/theta_3

alp_theta_3 = Sol_3(2);           %Solucion alp_3/theta_3

abs_alp_theta_3 = abs(Sol_3(2));  %Solucion |alp_3|/theta_3

Ang_3_long = round(angle(Sol_3)*180/pi,2);     %Angulos de u_3/theta_3 y alp_3/theta_3

fprintf('Los autovectores correpondientes al modo Fugoide son:\n')
fprintf('u_3/theta_3 = %s \n', num2str(double(u_theta_3)))
fprintf('|u_3|/theta_3 = %f \n',  abs_u_theta_3)
fprintf('alp_3/theta_3 = %s \n', num2str(double(alp_theta_3)))
fprintf('|alp_3|/theta_3 = %f\n', abs_alp_theta_3)
fprintf('phi_u_3 = %f [Deg]\nphi_alp_3 = %f [Deg]\n\n', Ang_3_long(1), Ang_3_long(2))

figure                            %Grafica de las soluciones
quiver(0,0,real(u_theta_3), imag(u_theta_3), LineWidth=2, Color="r")
hold on
quiver(0,0,real(alp_theta_3), imag(alp_theta_3), LineWidth=2, Color="b")
hold on
quiver(0,0,1,0, LineWidth=2, Color="k")
hold off
legend('u_3/\theta_3','\alpha_3/\theta_3','\theta_3')
axis equal
grid on
xlabel("Real")
ylabel("Imaginario")
title('Modo Fugoide')

%% Ecuacion caracteristica lateral-direccional

syms lambda_adim

D11_lat = 2*mu_lat*lambda_adim - C_y_beta;
D12_lat = -(C_y_p_adim*lambda_adim - C_z_s);
D13_lat = 2*mu_lat - C_y_r_adim;

D21_lat = -C_l_beta;
D22_lat = Inrc_x_adim_lat*lambda_adim^2 - C_l_p_adim*lambda_adim;
D23_lat = -(Jnrc_xz_adim_lat*lambda_adim + C_l_r_adim);

D31_lat = -C_n_beta;
D32_lat = -(Jnrc_xz_adim_lat*lambda_adim^2 + C_n_p_adim*lambda_adim);
D33_lat = Inrc_z_adim_lat*lambda_adim - C_n_r_adim;

Matriz_carac_lat = [D11_lat D12_lat D13_lat;
    D21_lat D22_lat D23_lat;
    D31_lat D32_lat D33_lat];
%Matriz caracteristica lateral-direccional

Ec_carac_lat = det(Matriz_carac_lat);
%Ecuacion caracteristica lateral-direccional

coeff_Det_carac_lat = fliplr(coeffs(Ec_carac_lat));
%Raices de la ecuacion caracteristica del modo lateral-direccional

fprintf('Las raices de la ecuacion caracteristica del modo lateral-direccional son:\n')
disp(round(coeff_Det_carac_lat,5))

%% Tiempos propios lateral-direccionales

autoval_lat = roots(coeff_Det_carac_lat);
%Autovalores de la ecuacion caracteristica lateral-direccional

fprintf('Los autovalores de la ecuacion caracteristica del modo lateral-direccional son:\n')
disp(round(autoval_lat,8))

autoval_lat_dim = autoval_lat/(b/(2*u_s));

fprintf('Los autovalores dimensionales del modo longitudinal son:\n')
disp(round(autoval_lat_dim,8))

t_mitad_1_lat = - log(2)/real(autoval_lat_dim(1));
%Tiempo mitad adimensional dado por el autovalor 1
w_nat_1_lat = sqrt(real(autoval_lat_dim(1))^2 + abs(imag(autoval_lat_dim(1)))^2);
%Frecuancia natural adimensional dada por el autovalor 1
amrtg_1_lat = - real(autoval_lat_dim(1))/sqrt(real(autoval_lat_dim(1))^2 + abs(imag(autoval_lat_dim(1)))^2);
%Amortiguamiento dado por el autovalor 1

tau_R_max = -4*Inrc_x/(dens*S*(b^2)*u_s*C_l_p_adim);
%Tiempo de modo

fprintf('Los tiempos propios del autovalor 1 correpondientes al modo de Convergencia en Balance son:\n')
fprintf('Tiempo medio 1/2 = %f [s]\nFrecuencia natural = %f [rad/s]\nAmortiguamiento = %f \nTiempo de modo = %f \n\n', t_mitad_1_lat, w_nat_1_lat, amrtg_1_lat, tau_R_max)

t_mitad_2_lat = - log(2)/real(autoval_lat_dim(2));                                             
%Tiempo mitad adimensional dado por el autovalor 2
w_nat_2_lat = sqrt(real(autoval_lat_dim(2))^2 + abs(imag(autoval_lat_dim(2)))^2);              
%Frecuancia natural adimensional dada por el autovalor 2
amrtg_2_lat = - real(autoval_lat_dim(2))/sqrt(real(autoval_lat_dim(2))^2 + abs(imag(autoval_lat_dim(2)))^2);  
%Amortiguamiento dado por el autovalor 2

fprintf('Los tiempos propios del autovalor 2 correpondientes al modo Espiral son:\n')
fprintf('Tiempo medio 1/2 = %f [s]\nFrecuencia natural = %f [rad/s]\nAmortiguamiento = %f \n\n', t_mitad_2_lat, w_nat_2_lat, amrtg_2_lat)

t_mitad_3_lat = - log(2)/real(autoval_lat_dim(3));                                               
%Tiempo mitad adimensional dado por los autovalores 3,4
T_osc_3_lat = 2*pi()/abs(imag(autoval_lat_dim(3)));                                               
%Tiempo oscilatorio adimensional dado por los autovalores 3,4
w_nat_3_lat = sqrt(real(autoval_lat_dim(3))^2 + abs(imag(autoval_lat_dim(3)))^2);                     
%Frecuancia natural adimensional dada por los autovalores 3,4
amrtg_3_lat = - real(autoval_lat_dim(3))/sqrt(real(autoval_lat_dim(3))^2 + abs(imag(autoval_lat_dim(3)))^2);   
%Amortiguamiento dado por los autovalores 3,4

fprintf('Los tiempos propios de los autovalores 3 y 4 correpondientes al modo de Balanceo Holandes son:\n')
fprintf('Tiempo medio 1/2 = %f [s]\nTiempo oscilatorio = %f [s]\nFrecuencia natural = %f [rad/s]\nAmortiguamiento = %f \nFrecuencia natural * Amortiguamiento = %f\n\n', t_mitad_3_lat, T_osc_3_lat, w_nat_3_lat, amrtg_3_lat, w_nat_3_lat*amrtg_3_lat)

%% Modos propios lateral-direccionales

M = [D11_lat D13_lat;
    D21_lat D23_lat];

N = [-D12_lat;
    -D22_lat];

f_1(lambda_adim) = M;
f_2(lambda_adim) = N;

A = f_1(autoval_lat(1));
B = f_2(autoval_lat(1));

Sol_1 = linsolve(A,B);               
%Soluciones del sistema de ecuaciones resultante


beta_phi_1 = Sol_1(1);               %Solucion Beta_1/phi_1

abs_beta_phi_1 = abs(Sol_1(1));      %Solucion |Beta_1|/phi_1

r_phi_1 = Sol_1(2);                  %Solucion r_1/phi_1

abs_r_phi_1 = abs(Sol_1(2));         %Solucion |r_1|/phi_1

Ang_1 = round(angle(Sol_1)*180/pi,2); %Angulos de Beta_1/phi_1 y r_1/phi_1

fprintf('Los autovectores correpondientes al modo de Convergencia en Balance son:\n')
fprintf('B_1/Phi_1 = %f \n|B_1|/Phi_1 = %f \nr_1/Phi_1 = %f \n|r_1|/Phi_1 = %f \nphi_B_1 = %f [Deg]\nphi_r_1 = %f [Deg]\n\n', beta_phi_1, abs_beta_phi_1, r_phi_1, abs_r_phi_1, Ang_1(1), Ang_1(2))




f_1(lambda_adim) = M;
f_2(lambda_adim) = N;

A = f_1(autoval_lat(2));
B = f_2(autoval_lat(2));

Sol_2 = linsolve(A,B);


beta_phi_2 = Sol_2(1);               %Solucion Beta_2/phi_2

abs_beta_phi_2 = abs(Sol_2(1));      %Solucion |Beta_2|/phi_2

r_phi_2 = Sol_2(2);                  %Solucion r_2/phi_2

abs_r_phi_2 = abs(Sol_2(2));         %Solucion |r_2|/phi_2

Ang_2 = round(angle(Sol_2)*180/pi,2); %Angulos de Beta_2/phi_2 y r_2/phi_2

fprintf('Los autovectores correpondientes al modo Espiral son:\n')
fprintf('B_2/Phi_2 = %f \n|B_2|/Phi_2 = %f \nr_2/Phi_2 = %f \n|r_2|/Phi_2 = %f \nphi_B_2 = %f [Deg]\nphi_r_2 = %f [Deg]\n\n', beta_phi_2, abs_beta_phi_2, r_phi_2, abs_r_phi_2, Ang_2(1), Ang_2(2))



A = f_1(autoval_lat(4));
B = f_2(autoval_lat(4));

Sol_3 = linsolve(A,B);


beta_phi_3 = Sol_3(1);                %Solucion Beta_3/phi_3

abs_beta_phi_3 = abs(Sol_3(1));       %Solucion |Beta_3|/phi_3

r_phi_3 = Sol_3(2);                   %Solucion r_3/phi_3

abs_r_phi_3 = abs(Sol_3(2));          %Solucion |r_3|/phi_3

Ang_3 = round(angle(Sol_3)*180/pi,2); %Angulos de Beta_3/phi_3 y r_3/phi_3

psi_phi_3 = r_phi_3/autoval_lat(4);   %Solucion psi_3/phi_3

abs_psi_phi_3 = abs(psi_phi_3);

Ang_psi_phi3 = round(angle(psi_phi_3)*180/pi,2);

fprintf('Los autovectores correpondientes al modo de Balanceo Holandes son:\n')
fprintf('B_3/Phi_3 = %s \n', num2str(double(beta_phi_3)))
fprintf('|B_3|/Phi_3 = %f \n',  abs_beta_phi_3)
fprintf('r_3/Phi_3 = %s \n', num2str(double(r_phi_3)))
fprintf('|r_3|/Phi_3 = %f\n', abs_r_phi_3)
fprintf('psi_3/Phi_3 = %s \n', num2str(double(psi_phi_3)))
fprintf('|Psi_3|/Phi_3 = %f\n', abs_psi_phi_3)
fprintf('phi_B_3 = %f [Deg]\nphi_r_3 = %f [Deg]\nphi_psi_3 = %f [Deg]\n\n', Ang_3(1), Ang_3(2), Ang_psi_phi3)

figure                               %Grafica de las soluciones
quiver(0,0,real(beta_phi_3), imag(beta_phi_3), LineWidth=2, Color="r")
hold on
quiver(0,0, real(psi_phi_3), imag(psi_phi_3), LineWidth=2, Color="b")
hold on
quiver(0,0,1,0, LineWidth=2, Color="k")
hold off
legend('\beta_3/\phi_3','\psi_3/\phi_3','\phi_3')
axis equal
grid on
xlabel("Real")
ylabel("Imaginario")
title('Modo Balanceo Holandes')
