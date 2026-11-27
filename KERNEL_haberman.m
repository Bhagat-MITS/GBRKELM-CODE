MAX_GMEAN=0;
MAX_TESOVA=0;
MAX_AUC_soft=0;
MAX_AUC_hard=0;
MAX_F_MEASURE=0;
  for lambda=-18:2:50                          
      for bias=-18:2:20
        
      for purity_threshold=0.85:0.03:1
          
          for trial=1:2
      
             [max_gmean1, max_tesova1,X1,Y1,AUC_soft1,AUC_hard1,F_measure1]= KERNEL_ELM_regularized_LXL_radbas('haberman-5-1tra_MM.dat','haberman-5-1tst_MM.dat', 1,'RBF_kernel',power(2,lambda),power(2,bias),purity_threshold);
             [max_gmean2, max_tesova2,X2,Y2,AUC_soft2,AUC_hard2,F_measure2]= KERNEL_ELM_regularized_LXL_radbas('haberman-5-2tra_MM.dat','haberman-5-2tst_MM.dat', 1,'RBF_kernel',power(2,lambda),power(2,bias),purity_threshold);
             [max_gmean3, max_tesova3,X3,Y3,AUC_soft3,AUC_hard3,F_measure3]= KERNEL_ELM_regularized_LXL_radbas('haberman-5-3tra_MM.dat','haberman-5-3tst_MM.dat', 1,'RBF_kernel',power(2,lambda),power(2,bias),purity_threshold);
             [max_gmean4, max_tesova4,X4,Y4,AUC_soft4,AUC_hard4,F_measure4]= KERNEL_ELM_regularized_LXL_radbas('haberman-5-4tra_MM.dat','haberman-5-4tst_MM.dat', 1,'RBF_kernel',power(2,lambda),power(2,bias),purity_threshold);
             [max_gmean5, max_tesova5,X5,Y5,AUC_soft5,AUC_hard5,F_measure5]= KERNEL_ELM_regularized_LXL_radbas('haberman-5-5tra_MM.dat','haberman-5-5tst_MM.dat', 1,'RBF_kernel',power(2,lambda),power(2,bias),purity_threshold);

             AMEAN_OF_MAX_GMEAN(trial)= (max_gmean1 + max_gmean2 + max_gmean3 + max_gmean4 + max_gmean5)/5;
             AMEAN_OF_MAX_TESOVA(trial)= (max_tesova1 + max_tesova2 + max_tesova3 + max_tesova4 + max_tesova5)/5;
             AMEAN_OF_MAX_AUC_soft(trial)= (AUC_soft1 +AUC_soft2 +AUC_soft3 +AUC_soft4 + AUC_soft5)/5;
             AMEAN_OF_MAX_AUC_hard(trial)= (AUC_hard1 +AUC_hard2 +AUC_hard3 +AUC_hard5 + AUC_hard5)/5;
             AMEAN_OF_MAX_F_MEASURE(trial)= (F_measure1 + F_measure2 + F_measure3 + F_measure4 + F_measure5)/5;
          end
         MEAN_OF_MAX_GMEAN=mean(AMEAN_OF_MAX_GMEAN);
         MEAN_OF_MAX_TESOVA=mean(AMEAN_OF_MAX_TESOVA);
         MEAN_OF_MAX_AUC_soft=mean(AMEAN_OF_MAX_AUC_soft);
          MEAN_OF_MAX_AUC_hard=mean(AMEAN_OF_MAX_AUC_hard);
         MEAN_OF_MAX_F_MEASURE=mean(AMEAN_OF_MAX_F_MEASURE);
         
         STDGMN=std(AMEAN_OF_MAX_GMEAN);
         STDTESOVA=std(AMEAN_OF_MAX_TESOVA);
          STDAUC_soft=std(AMEAN_OF_MAX_AUC_soft);
           STDAUC_hard=std(AMEAN_OF_MAX_AUC_hard);
         STDFM=std(AMEAN_OF_MAX_F_MEASURE);

            if ( MEAN_OF_MAX_GMEAN > MAX_GMEAN)
                 MAX_GMEAN=MEAN_OF_MAX_GMEAN;
                 save('KERNEL_MAX_GMEAN_haberman_1LXL1_MM')
            end

            if ( MEAN_OF_MAX_TESOVA > MAX_TESOVA)
                 MAX_TESOVA=MEAN_OF_MAX_TESOVA;
                 save('KERNEL_MAX_TESOVA_haberman_1LXL1_MM')
            end
             if ( MEAN_OF_MAX_AUC_soft > MAX_AUC_soft)
                 MAX_AUC_soft=MEAN_OF_MAX_AUC_soft;
                 save('KERNEL_MAX_AUC_soft_haberman_1LXL1_MM')
             end
             if ( MEAN_OF_MAX_AUC_hard > MAX_AUC_hard)
                 MAX_AUC_hard=MEAN_OF_MAX_AUC_hard;
                 save('KERNEL_MAX_AUC_soft_haberman_1LXL1_MM')
            end

            if ( MEAN_OF_MAX_F_MEASURE > MAX_F_MEASURE)
                 MAX_F_MEASURE=MEAN_OF_MAX_F_MEASURE;
                 save('KERNEL_MAX_F_MEASURE_haberman_1LXL1_MM')
            end
      end % end purity_threshold
      end %end bias loop
  end %end lambda loop
