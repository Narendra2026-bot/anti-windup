clear all
close all;

umin = -10;
umax = 10;

%reference signal
ref_amp = 10;
ref_period = 10;
ref_dutyCycle = 50;

simulation_type = 'windup';
%simulation_type = 'anti_windup'

if strcmp(simulation_type,'windup')
    
    outdata = sim('anti_windupSimulink');
    t = outdata.y.time;
    y = outdata.y.signals.values;
    ref = outdata.r;
    u = outdata.u.signals.values;
    u_before = outdata.u_before.signals.values;
    
    %first figure;
    figure(1);
    hold off;
    ph1(1) = plot(t,ref,'k--');
    hold on;
    ph1(2) = plot(t,y,'b');
    grid on;
    set(ph1,'linewidth',2);
    set(gca,'fontsize',18);
    xlabel('time (sec)');
    ylabel('y and ref');
    legend('ref','PI');
    
    %second figure
    figure(2);
    hold off;
    ph1(1) = plot(t,u_before,'k--');
    hold on;
    ph1(2) = plot(t,u,'b');
    grid on;
    set(ph1,'linewidth',2);
    set(gca,'fontsize',18);
    xlabel('time (sec)');
    ylabel('control signals');
    legend('integral of error','u - actual');
    title('PI')

else

    % run PI controller without anti-windup
    outdata = sim('anti_windupSimulink');

    % save original PI results
    tout_PI = outdata.y.time;
    ref_PI = outdata.r;
    y_PI = outdata.y.signals.values;
    eint_PI = outdata.simout1.signals.values;
    u_actual_PI = outdata.u.signals.values;

    % first figure
    figure(1);
    hold off;
    ph1(1) = plot(tout_PI,ref_PI,'k--');
    hold on;
    ph1(2) = plot(tout_PI,y_PI,'b');

    % second figure
    figure(2);
    hold off;
    ph = plot(tout_PI,eint_PI,'r--',tout_PI,u_actual_PI,'b');
    grid on;
    set(ph,'linewidth',2);
    set(gca,'fontsize',18);
    xlabel('time (sec)');
    ylabel('control signals');
    legend('Integral state','Actual control u');
    title('PI')

    % run anti-windup simulation
    outdata = sim('anti_windupSimulink_A');

    % extract anti-windup results
    tout = outdata.y.time;
    ref = outdata.r;
    y = outdata.y.signals.values;
    eint = outdata.simout1.signals.values;
    u_actual = outdata.u.signals.values;

    % overlay results on figure 1
    figure(1);
    hold on;
    ph1(3) = plot(tout,y,'r');
    grid on;
    set(ph1,'linewidth',2);
    set(gca,'fontsize',18);
    xlabel('time (sec)');
    ylabel('y and ref');
    legend('ref','PI','PI with anti windup');

    % integrator states with anti-windup
    figure(3);
    ph = plot(tout,eint,'r--',tout,u_actual,'b');
    grid on;
    set(ph,'linewidth',2);
    set(gca,'fontsize',18);
    xlabel('time (sec)');
    ylabel('control signals');
    legend('Integral state','Actual control u');
    title('PI with anti-windup')

end;