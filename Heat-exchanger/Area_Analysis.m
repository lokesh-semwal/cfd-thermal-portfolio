

T_hi = 140 ;
T_ho = 80   ; 
T_ci = 20   ;
T_co = 60    ;
Cp_h = 4000  ;
U = 450      ;


m_h_sweep = linspace(0.5, 4.0, 25);


Q = m_h_sweep * Cp_h * (T_hi - T_ho);
Q_sweep = m_h_sweep * Cp_h * (T_hi - T_ho);


dT1_counter = T_hi - T_co;
dT2_counter = T_ho - T_ci;
LMTD_counter = (dT1_counter - dT2_counter) /log(dT1_counter / dT2_counter);


dT1_co = T_hi - T_ci;
dT2_co = T_ho - T_co;
LMTD_co = (dT1_co - dT2_co) / np.log(dT1_co / dT2_co);


A_counter = Q_sweep / (U * LMTD_counter);
A_co = Q_sweep / (U * LMTD_co);



plot(m_h_sweep, A_counter, 'o-', color='teal', label='Counter-current Area ($A_{counter}$)')
plot(m_h_sweep, A_co, 's--', color='crimson', label='Co-current Area ($A_{co}$)')


plt.title('Required Heat Exchanger Area vs. Hot Fluid Mass Flow Rate', fontsize=14, pad=15)
plt.xlabel('Hot Fluid Mass Flow Rate, $\dot{m}_h$ (kg/s)', fontsize=12)
plt.ylabel('Required Area, $A$ ($m^2$)', fontsize=12)
plt.grid(True, linestyle='--', alpha=0.6)
plt.legend(fontsize=11)


plt.tight_layout()
plt.show()