# Skin microbiome model

Explore which of seven common skin microbes dominates on oily or dry, open or closed skin.

![Output of the example](example.png)

## Background

Skin microbes compete for food, skin lipids and oxygen, suppress each other, and C. acnes produces propionic acid that slows others. The model writes this as eleven coupled differential equations: seven species and four substances. Changing the supply of lipid and oxygen moves the community from Corynebacterium and staphylococci to C. acnes.

## Requirements

Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

## Files

| File | Content |
|---|---|
| `community_ode.m` | Right-hand side: y = [7 abundances; food; lipid; oxygen; propionic acid]. |
| `community_parameters.m` | Default parameters of the seven-species skin community (relative units). |
| `dominance_map.m` | Index of the most abundant species for each lipid and oxygen supply. |
| `simulate_community.m` | Time course for a constant supply [food lipid oxygen]. |
| `run_example.m` | Example that draws the figure above |
| `test_tool.m` | Checks; prints PASS |

## Functions: inputs and outputs

```text
dy = community_ode(~,y,p)
   Right-hand side: y = [7 abundances; food; lipid; oxygen; propionic acid].
      dX/dt = X.*(r.*growth - mu - alpha*X - gamma*P), with growth set by food, lipid, oxygen.
      p from community_parameters plus the supplies p.sF, p.sL, p.sO.

p = community_parameters()
   Default parameters of the seven-species skin community (relative units).
      Illustrative values chosen to give plausible niches; they are not fitted to data.
      Order: C. acnes, S. epidermidis, S. hominis, S. aureus, Corynebacterium, Micrococcus, Malassezia

D = dominance_map(p,sL,sO,sF,tend)
   Index of the most abundant species for each lipid and oxygen supply.
      sL, sO vectors, sF food supply, tend end time; D(i,j) belongs to sO(i), sL(j)

[t,X,E] = simulate_community(p,supply,tend,X0)
   Time course for a constant supply [food lipid oxygen].
      tend end time, X0 start abundances (7x1, default 0.1)
      t time, X abundances (columns = species), E = [food lipid oxygen acid]
```

## Checks

`test_tool.m` checks: Resource levels of sterile skin, positive abundances, the exact steady state of one species alone, settling to a constant state, and C. acnes dominance on oily, closed skin.

## Limits

The parameters are illustrative, in relative units, and are not fitted to measurements. Use the model for qualitative questions only.

## Origin

- Author: G. Alagappan
- Original codes: 2026-04-20 to 2026-10-16
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2026-04-20 to 2026-10-16; rewritten or packaged in December 2026.

## Please cite

No publication of the author on this topic was found. If you use this code, please cite this repository: G. Alagappan, "Skin microbiome model", with the year and the web address of the repository.

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
