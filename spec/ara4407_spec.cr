require "spec"
require "../src/ara4407"

describe Ara4407 do
  it "identifies itself in three languages" do
    Ara4407.summary("en").should contain("ARA 4407")
    Ara4407.summary("pt").should contain("ARA 4407")
    Ara4407.summary("es").should contain("ARA 4407")
  end

  it "has ideas in EN, PT and ES" do
    Ara4407::IDEAS.size.should eq(4)
    Ara4407::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4407.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4407::Task.new("a", true), Ara4407::Task.new("b")]
    Ara4407.tasks_done(tasks).should eq(1)
    guests = [Ara4407::Guest.new("Ana", 1, true), Ara4407::Guest.new("Bob", 2)]
    Ara4407.confirmed_count(guests).should eq(1)
    Ara4407.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4407.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4407::Moment.new("20:00", "toast"), Ara4407::Moment.new("19:00", "arrival")]
    Ara4407.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4407.search_ideas("", "en").size.should eq(4)
    Ara4407.privacy_note("en").should contain("device")
    Ara4407.privacy_note("pt").should contain("aparelho")
    Ara4407.privacy_note("es").should contain("dispositivo")
  end
end
