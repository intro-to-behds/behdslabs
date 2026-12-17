#' Real photo or AI-generated? One judgement per participant
#'
#' Simulated results of an online experiment in which each of 600
#' participants sees one image and judges whether it is a real photograph or
#' an AI-generated image. The type of image and whether the participant has
#' to answer under time pressure are assigned at random; familiarity with
#' generative AI tools is measured with a short questionnaire. Each participant gives one judgement,
#' so the observations are independent. Commonly used to illustrate logistic
#' regression: a binary outcome (correct or not), odds ratios, predicted
#' probabilities and interactions.
#'
#' \itemize{
#'   \item id. Participant identifier.
#'   \item ai_familiarity. Familiarity with generative AI tools, the score
#'     of a short questionnaire from 0 (never used them) to 10 (use them
#'     every day), with one decimal: a numerical variable, not a 0-10
#'     rating.
#'   \item image_type. The image shown, \code{photo} or \code{illustration}
#'     (randomised, 300 each).
#'   \item time_pressure. Whether the participant had to answer within three
#'     seconds, \code{no} or \code{yes} (randomised, 300 each).
#'   \item correct. 1 if the judgement (real or AI) was correct, 0 otherwise.
#' }
#'
#' @details Teaching connection: it extends the "real or AI?" guessing
#'   example used to introduce p-values with the binomial distribution (how
#'   surprising are 15 correct answers out of 20?). There the question is
#'   whether people do better than chance; here it is what makes them more
#'   or less accurate. Because \code{image_type} and \code{time_pressure}
#'   are randomised, their odds ratios can be read causally;
#'   \code{ai_familiarity} is measured, not assigned, so its association is
#'   only an association.
#'
#' @docType data
#'
#' @usage real_or_ai
#'
#' @format An object of class \code{"data.frame"}.
#'
#' @keywords datasets
#'
#' @source Simulated in \code{data-raw/reflavor_datasets.R} with a fixed
#'   seed. Familiarity is drawn from a normal distribution (mean 5, SD 2.2),
#'   truncated to 0-10 and rounded to one decimal (until 0.14.0 it was
#'   rounded to an integer). \code{correct} is drawn from a Bernoulli
#'   distribution whose log-odds are
#'   1.1 + 0.15 (familiarity - 5) - 0.7 (time pressure) - 0.3 (illustration)
#'   - 0.4 (time pressure x illustration).
#'
#' @note These are not real data. They are simulated to have plausible
#'   properties (accuracy above chance, lower under time pressure and for
#'   illustrations, higher with familiarity). Unlike most behdslabs datasets,
#'   this one is not a transform of a dslabs dataset.
#'
#' @examples
#' real_or_ai |> head()
#' with(real_or_ai, tapply(correct, time_pressure, mean))
#' fit <- glm(correct ~ time_pressure + ai_familiarity, family = binomial,
#'            data = real_or_ai)
#' exp(coef(fit))
"real_or_ai"
