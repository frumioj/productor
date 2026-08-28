package productor

import "time"

#ProductStrategy: {
	product:     string
	vision:      string
	frame_start: string & time.Format("2026-01")
	frame_end:   string & time.Format("2026-01")
	objectives: [...#Objective]
}

#Objective: {
	id:          string
	title:       string
	description: string
	key_results: [...#KeyResult]
}

#KeyResult: {
	id:           string
	description:  string
	target:       number | string
	current_val?: number | string
	metric_unit:  string
	status?:      "not_started" | "on-track" | "at_risk" | "off-track" | "done"
	frame_start:  string & time.Format("2026-01")
	frame_end:    string & time.Format("2026-01")
	inits: [...#Initiative]
}

// Gherkin requirement targets

#Feature: {
	id:          string
	title:       string
	description: string
	customers: [...#Customer]
	user_story: {
		as_a:    string
		i_want:  string
		so_that: string
	}
	scenarios: [...#Scenario]
}

#Scenario: {
	id:          string
	title:       string
	description: string
	rule?:       string // Gherkin rule
	tags?: [...string]
	type: *"Scenario" | "Scenario Outline" // default to standard
	background?: [...string] // optional setup steps
	given: [...string]
	when: [...string]
	then: [...string]
	examples?: [...#ExampleRow] // if type is "Scenario Outline"
}

#Customer: {
	name:    string
	contact: string
}
