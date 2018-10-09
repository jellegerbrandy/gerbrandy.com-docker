from basic_tests import BaseTestCase

from gerbrandy import models


class PageTestCase(BaseTestCase):
    def test_index(self):

        response = self.app.get('/')
        # we expect all portfolio items to show up on the index page
        portfolio_pages = models.Page.objects.filter(tags__name='portfolio').all()
        self.assertTrue(portfolio_pages, portfolio_pages)
        for page in portfolio_pages:
            self.assertContains(response, page.title)
            self.assertContains(response, page.subtitle)
        
        for page in portfolio_pages:
            response = self.app.get('/' + page.slug + '/')
            self.assertContains(response, page.title)
            self.assertContains(response, page.subtitle)

    def test_admin(self):
        self.app.get('/', user='admin')

    def test_sitemap(self):
        self.app.get('/sitemap.xml')
