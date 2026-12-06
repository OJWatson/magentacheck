#' Constants shared by the run, collect and compare code
#'
#' @name constants
NULL

#' @rdname constants
#' @export
CHUNK_DAYS <- 73L

#' @rdname constants
#' @export
WINDOW <- c(4, 10)

#' @rdname constants
#' @export
BANDS <- c("0-1", "1-2", "2-5", "5-10", "10-15", "15-20", "20-40", "40+")

#' @rdname constants
#' @export
BAND_METRICS <- c("age_share", "S", "D", "A", "U", "T", "prev_micro",
                  "IB", "ICA", "ICM", "ID", "IVA", "IVM",
                  "b_inf", "phi_clin", "theta_sev", "q_det")

#' @rdname constants
#' @export
REFERENCE <- c(model = "ms", config = "parity_imos")

#' @rdname constants
#' @export
CONFIGS <- c(parity_imos = "individual mosquitoes", parity = "mosquito ODE")
