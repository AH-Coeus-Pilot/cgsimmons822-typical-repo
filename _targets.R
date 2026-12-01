source("packages.R")

list(
  
  tar_target(
    data,
    mtcars
  ),
  
  tar_target(
    model,
    lm(mpg ~ wt + hp, data = data)
  ),
  
  tar_target(
    coefficients,
    broom::tidy(model)
  ),
  
  tar_target(
    plot_file,
    {
      ggplot(data, aes(wt, mpg)) +
        geom_point() +
        geom_smooth(method = "lm", se = FALSE)
      

    }
  )
  
)