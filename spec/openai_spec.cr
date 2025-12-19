require "./spec_helper"

describe OpenAI do
  it "has a version" do
    OpenAI::VERSION.should_not be_nil
  end
end
