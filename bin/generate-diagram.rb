#!/usr/bin/env ruby
# frozen_string_literal: true

project = 'tools/diagram-generator'

# Build first, on its own, so that compiler warnings (which `dotnet run` writes
# to standard output) end up in the job log instead of in the diagram.
build_output = `dotnet build #{project} --nologo 2>&1`
warn build_output
abort('Building the diagram generator failed') unless $?.success?

# run `generate-diagram` project and capture its output
diagram_contents = `dotnet run --no-build --project #{project}`
abort('Running the diagram generator failed') unless $?.success?

doc_template_contents = File.read('./docs/activities-and-events.md-template')
rendered_contents = doc_template_contents.sub('{{diagram}}', diagram_contents)

File.write('./docs/activities-and-events.md', rendered_contents)
