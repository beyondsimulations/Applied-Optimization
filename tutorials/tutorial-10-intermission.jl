# -*- coding: utf-8 -*-
# ---
# jupyter:
#   jupytext:
#     text_representation:
#       extension: .jl
#       format_name: percent
#       format_version: '1.3'
#       jupytext_version: 1.17.3
#   kernel_info:
#     name: julia
#   kernelspec:
#     display_name: Julia
#     language: julia
#     name: julia
# ---

# %% [markdown]
# # Tutorial X - Intermission: Exam Preparation
#
# Applied Optimization with Julia
#
# # Introduction
#
# This tutorial is another short intermission to give you an idea of the
# structure of the exam. The mock exam sums to **60 points** and each
# point corresponds to approximately one minute of work, so plan for
# roughly 60 minutes. You can hand in your answers at the end to receive
# half a **bonus point**, if at least 75% of the answers are correct and
# you describe your work clearly. If you have any questions or suggestions
# on how to improve the structure of the exam, feel free to ask.
#
# The exam is just meant to be a **tool** to check your understanding of
# the material and to give you a chance to show your skills. It is not
# meant to be a stressful event or a punishment. If you have followed the
# course and put in the effort, you should be able to pass the exam with a
# good grade.
#
# > **Tip**
# >
# > As some of these tasks are difficult to answer on a computer, you can
# > hand in your answer scanned or written digitally on a tablet or
# > laptop.
#
# # Part I
#
# ## 1.a (6 Points)
#
# As temperatures rise due to global warming, so does the demand for ice
# cream. The ice cream company was amazed by your transportation plan from
# the lecture and asked if you could help with its production plan.
#
# The company wants to optimize its production to keep up with the
# customer demand. It makes different flavors of ice cream and stores them
# in a warehouse with unlimited capacity. Each flavor has its own
# production time per unit and no setup time. Each flavor has a demand per
# period, which must be met. At the start of the first period, the
# warehouse holds 100 units of each flavor.
#
# Producing a flavor in a period requires a setup, which costs a fixed
# amount, identical for all flavors and periods. Storage costs differ per
# flavor but are identical for all periods. They are charged per unit left
# in the warehouse at the end of each period.
#
# Each period is one shift with a fixed number of hours, identical for all
# periods, and the production of a period must fit into its shift. The
# objective is to minimize the total cost of setups and storage while
# meeting all demands.
#
# Define all sets, parameters and variables required to model the problem
# described above. Choose your own notation. Make sure to explicitly state
# in your notation which elements are sets, parameters and variables.
#
# > **Tip**
# >
# > You don’t need the objective function or constraints yet.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 1.b (3 Points)
#
# Please define the objective function to model the described problem
# based on your defined notation.
#
# > **Tip**
# >
# > If you need additional sets, parameters or variables that are not yet
# > defined, please define them as well.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 1.c (6 Points)
#
# Please define all necessary constraints and the variable domains to
# model the described problem based on your notation.
#
# > **Tip**
# >
# > If you need additional sets, parameters or variables that are not yet
# > defined, please define them as well.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 1.d (2 Points)
#
# Which problem class does your model from 1.a to 1.c belong to (e.g., LP,
# MIP, binary problem)?
#
# Please justify your answer briefly.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 1.e (9 Points)
#
# Due to the company’s success, workers demand to be paid for their shifts
# and compensation for working overtime. In the future, each shift hour
# costs a fixed wage, identical for all periods, and workers are paid for
# the full shift regardless of how much is produced. If the production
# time in one period exceeds the shift length, workers have to work
# overtime. Each hour of overtime costs 50% more than a regular shift
# hour. Furthermore, overtime of more than half a shift length per period
# is not allowed for legal reasons.
#
# How can you expand your model to reflect this new situation? Write down
# all additional or modified sets, parameters, variables, constraints and
# the objective function while describing each with a few words.
#
# > **Tip**
# >
# > Note that you only need to write down new and modified elements!

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 1.f (4 Points)
#
# What assumptions are made in the model that might not hold in the real
# world?
#
# Please describe two assumptions (2 points each) in 1-3 sentences each
# and explain briefly why they might not hold.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# # Part II
#
# ## 2.a (6 Points)
#
# Throughout the course, we covered several different optimization
# problems. For one of the following two problems, briefly:
#
# - Describe the main objective of the problem (2 points)
# - Describe two key assumptions of the model (2 points per assumption)
#
# Choose from:
#
# - Transportation Problem (Solar Panel Transport)
# - Split Order Minimization Problem (E-Commerce)

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 2.b (4 Points)
#
# You are trying to solve the capacitated vehicle routing problem with
# more than 500 customers and 10 vehicles. Unfortunately, the solver does
# not find a solution in reasonable time. What could you try instead?
#
# Please describe one approach and name one advantage and one disadvantage
# of it in a few sentences.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 2.c (3 Points)
#
# Suppose you aim to improve the shifts of workers in a hospital. As the
# administration finds it difficult to find new workers, they want to
# optimize the shifts of the current workers to improve their
# satisfaction. Which objective could the model use?
#
# Please describe the objective in words and explain why it fits the
# problem.
#
# > **Tip**
# >
# > You don’t need to write any code or mathematical model here!

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 2.d (2 Points)
#
# What is the purpose of a solver used in Mathematical Programming?
#
# Please answer in your own words in 2-3 sentences.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# # Part III
#
# ## 3.a (3 Points)
#
# Create a JuMP variable with the following properties: A continuous
# variable `Production[t,p]` for time periods $t \in 1:T$ and products
# $p \in 1:P$ which must be non-negative and has an upper bound stored in
# parameter `capacity[t,p]`. All parameters (`T`, `P`, `capacity`) are
# already defined, but the model is not created yet.
#
# Write the JuMP code that creates the model and defines the variable.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 3.b (3 Points)
#
# Write JuMP code to implement the following constraint:
#
# $$\sum_{f \in F} Y_{f,z} \leq 1 \quad \forall z \in Z$$
#
# Assume that the binary variable `Y`, the sets `F` and `Z`, and the model
# `model` are already defined.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 3.c (2 Points)
#
# You are given the following JuMP code for a model called `model`, with a
# constraint that is not correctly implemented.
#
# ``` julia
# @constraint(sum(X[i,j] for i in 1:10, j in 1:5) == 10)
# ```
#
# Please explain why the constraint is not correctly implemented and how
# it can be fixed.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 3.d (2 Points)
#
# What is the difference between a tuple and an array (vector) in Julia?
#
# Please describe the difference in 1-3 sentences.

# %% [raw] raw_mimetype="typst"
# #pagebreak()

# %% [markdown]
# ## 3.e (5 Points)
#
# You are given the following code in Julia:

# %%
mySet = 1:8
vectorA = ["Hello", "World"]
for i in mySet
    if i <= 2
        println(vectorA[i])
    elseif i <= 4
        println(vectorA[i-2])
    elseif i > 6 && i <= 8
        println("This is $i")
    elseif i == 9
        break
    else
        println("Hi $i")
    end
end

# %% [markdown]
# Please write down the output of the code.

# %% [raw] raw_mimetype="typst"
# #pagebreak()
