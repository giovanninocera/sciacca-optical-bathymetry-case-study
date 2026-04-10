# Public Release Policy

## Short answer

Publishing a subset of the original data is acceptable only if the subset is legally redistributable and technically safe.

## Practical rule used in this repository

A data artifact is public-safe only when all of the following are true:

- the redistribution rights are clear,
- the artifact does not contain restricted multibeam values,
- the artifact does not preserve location-precise content that would make reconstruction practical,
- the artifact is not merely a cropped or downsampled version of private survey data,
- the release improves understanding of the method without exposing the protected asset itself.

## Accepted release types

- synthetic toy datasets,
- non-georeferenced PNG figures,
- summary tables,
- cleaned method code,
- prose explanations.

## Rejected release types

- raw multibeam rasters,
- cropped multibeam rasters,
- sparse point exports from private multibeam if they still represent the survey,
- raw georeferenced optical rasters when redistribution rights are unclear,
- derived rasters that preserve restricted spatial content.

## Conclusion

For this repository, the safe final decision is to publish no real sensitive subset at all.
