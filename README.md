# Novel Granular-Ball-Based Kernel Extreme Learning Machine for Robust Classification

MATLAB implementation of the Granular-Ball Kernel Extreme Learning Machine (GB-KELM), developed for the research work of the same title.

## Method

1. Granular balls are constructed by recursive k-means partitioning with k = 2. A ball is split until its purity reaches the purity threshold. The two initial centres are the majority-class mean and the mean of the remaining samples in the ball.
2. Each ball is represented by its centre and labelled with its majority class.
3. The kernel ELM is trained on the ball centres: `beta = (lambda*I + Omega)^(-1) * T`.
4. A test sample is assigned to the class with the largest output.

No class-specific weight or cost is used.

## Files

| File | Description |
|---|---|
| `KERNEL_ELM_regularized_LXL_radbas.m` | GB-KELM training, testing and evaluation |
| `KERNEL_haberman.m` | Grid search on the haberman dataset |
| `KERNEL_glass0.m` | Grid search on the glass0 dataset |

## Requirements

- MATLAB
- Statistics and Machine Learning Toolbox (`confusionmat`, `perfcurve`)

## Data format

Plain numeric files with the class label in the first column and the features in the remaining columns. Each dataset uses five training/testing splits, for example:

```
haberman-5-1tra_MM.dat   haberman-5-1tst_MM.dat
...
haberman-5-5tra_MM.dat   haberman-5-5tst_MM.dat
```

Place the data files in the same folder as the scripts.

## Usage

Run `KERNEL_haberman` or `KERNEL_glass0` from the MATLAB command window.

A single split can be evaluated directly:

```matlab
lambda = 1e-2; gamma = 1e-1; purity = 0.94;
[gmean,acc,X,Y,auc,~,fm] = KERNEL_ELM_regularized_LXL_radbas( ...
    'haberman-5-1tra_MM.dat','haberman-5-1tst_MM.dat', ...
    1,'RBF_kernel',1/lambda,gamma,purity);
```

The function argument `C` equals `1/lambda`.

## Hyperparameter search space

| Parameter | Values |
|---|---|
| Regularization parameter, lambda | {1e-5, 1e-4, ..., 1e0} |
| Kernel width parameter, gamma | {1e-4, 1e-3, ..., 1e1} |
| Purity threshold | {0.85, 0.88, 0.91, 0.94, 0.97, 1} |

The RBF kernel is `K(x,z) = exp(-||x - z||^2 / gamma)`.

## Evaluation

The scripts report G-mean, accuracy, AUC and F-measure, averaged over the five splits. The best parameters are selected separately for each measure.

Note: `AUC_hard` returned by the function is a placeholder (always 1) and is not a result.

## Related work

The implementation incorporates portions of the methodology of [1]. Reference [2] is cited for parameter setting in hyperparameter optimization.

1. A. Quadir, M. Sajid, M. Tanveer, P. N. Suganthan, "Enhanced Feature Based Granular Ball Twin Support Vector Machine," *IEEE Transactions on Emerging Topics in Computational Intelligence*, 2026.
2. M. Akhtar, M. Tanveer, M. Arshad, "RoBoSS: A robust, bounded, sparse, and smooth loss function for supervised learning," *IEEE Transactions on Pattern Analysis and Machine Intelligence*, vol. 47, no. 1, pp. 149-160, 2024.

## Citation

If you use this code, please cite the work "Novel Granular-Ball-Based Kernel Extreme Learning Machine for Robust Classification" and the references below where relevant.

```bibtex
@article{quadir2026efgbtsvm,
  title   = {Enhanced Feature Based Granular Ball Twin Support Vector Machine},
  author  = {Quadir, A. and Sajid, M. and Tanveer, M. and Suganthan, P. N.},
  journal = {IEEE Transactions on Emerging Topics in Computational Intelligence},
  year    = {2026}
}

@article{akhtar2024roboss,
  title     = {{RoBoSS}: A robust, bounded, sparse, and smooth loss function for supervised learning},
  author    = {Akhtar, Mushir and Tanveer, M. and Arshad, Mohd},
  journal   = {IEEE Transactions on Pattern Analysis and Machine Intelligence},
  volume    = {47},
  number    = {1},
  pages     = {149--160},
  year      = {2024},
  publisher = {IEEE}
}
```
