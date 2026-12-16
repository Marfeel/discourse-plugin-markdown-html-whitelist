# frozen_string_literal: true

RSpec.describe "Form elements in a post" do
  fab!(:user) { Fabricate(:user, trust_level: TrustLevel[0]) }

  before { SiteSetting.discourse_plugin_markdown_html_whitelist_enabled = true }

  def cooked_post(raw)
    PostCreator.create!(user, title: "Form elements in a post body", raw: raw).cooked
  end

  it "removes a form action that points to another host" do
    cooked = cooked_post(<<~HTML)
      <form action="https://example.com/collect" method="POST">
      <input type="password" name="secret">
      <button type="submit">Send</button>
      </form>
    HTML

    expect(cooked).to include("<form>")
    expect(cooked).not_to include("example.com")
    expect(cooked).not_to include("action=")
    expect(cooked).not_to include("method=")
  end

  it "removes a form action with a script scheme" do
    cooked = cooked_post(<<~HTML)
      <form action="JavaScript:alert(document.domain)">
      <input type="submit" value="Go">
      </form>
    HTML

    expect(cooked).not_to include("action=")
    expect(cooked.downcase).not_to include("javascript:")
  end

  it "removes an action that only starts with the signup URL" do
    cooked = cooked_post(<<~HTML)
      <form action="https://hub.marfeel.com/signup.example.com/collect">
      <input type="submit" value="Go">
      </form>
    HTML

    expect(cooked).not_to include("action=")
  end

  it "keeps the signup form of the pricing pages" do
    cooked = cooked_post(<<~HTML)
      <form action="https://hub.marfeel.com/signup" method="GET">
      <select name="extraFeedsPack"><option value="0">10</option></select>
      <input type="button" value="cancel subscription" id="cancel">
      <input type="submit" value="Get Started">
      </form>
    HTML

    expect(cooked).to include('<form action="https://hub.marfeel.com/signup" method="GET">')
    expect(cooked).to include('<select name="extraFeedsPack">')
    expect(cooked).to include('<option value="0">')
    expect(cooked).to include('<input type="button" value="cancel subscription" id="cancel">')
    expect(cooked).to include('<input type="submit" value="Get Started">')
  end
end
