require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  # describe "Pages" do
  subject { page }
  describe "Home page" do
    before { visit home_path }

    it { should have_selector("title", text: full_title("")) }
    it "should have the content 'C&C'" do
      visit "/pages/home"
      page.should have_content("C&C")
  end
end

describe "Help page" do
  before { visit help_path }

    it { should have_selector("h1",    text: "Help") }
    it { should have_selector("title", text: full_title("Help")) }
  it "should have the content 'Help'" do
    visit "/pages/help"
    page.should have_content("Help")
  end
end

describe "About page" do
  it "should have the content 'About Us'" do
    visit "/pages/about"
    page.should have_content("About Us")
  end
  before { visit about_path }

    it { should have_selector("h1",    text: "About") }
    it { should have_selector("title", text: full_title("About Us")) }
end

  describe "Login page" do
    before { visit login_path }

    it { should have_selector("title", text: full_title("Sign in")) }
    it "should have the content 'login'" do
      visit "/pages/login"
      page.should have_content("login")
    end
  end



  describe "regonm page" do
    before { visit regonm_path }

    it { should have_selector("title", text: full_title("Registration on meeting")) }
    it "should have the content 'regonm'" do
      visit "/pages/RegOnM"
      page.should have_content("regonm")
    end
  end

  describe "regonmc page" do
    before { visit regonmc_path }

      it { should have_selector("title", text: full_title("Congradulations")) }
    it "should have the content 'regonmc'" do
      visit "/pages/regonmc"
      page.should have_content("regonmc")
    end
  end

  describe "Contact page" do
      before { visit contact_path }

      it { should have_selector("h1",    text: "Contact") }
      it { should have_selector("title", text: full_title("Contact")) }
  end
end
