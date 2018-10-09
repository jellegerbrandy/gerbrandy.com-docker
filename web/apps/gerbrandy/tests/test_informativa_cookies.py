# encoding=utf-8
#
# copyright Gerbrandy SRL
# www.gerbrandy.com
# 2013
#


from django.contrib.sites.models import get_current_site
from django.conf import settings
from django.core.urlresolvers import reverse

from common import BaseTestCase
from dottcom import models


class InformativaTestCase(BaseTestCase):

    def test_if_informative_is_present(self):
        for skin_code in settings.AVAILABLE_SKINS:
            if skin_code in ['skin_gladschool']: #, 'skin_dottcom_1', 'skin_dottcom_classic']:
                continue
#             if skin_code in ['skin_castroflorio']:
#                 continue
            print 'testing for', skin_code
            self.set_skin(skin_code)
            response = self.app.get('/informativa-cookies/')
            self.assertContains(response, 'trattamento dei dati personali')
            response = self.app.get('/informativa-privacy/')
            self.assertContains(response, 'TITOLARE DEL TRATTAMENTO')

            # check if these links are on each page
            response = self.app.get('/')
            self.assertTrue('href="/informativa-privacy' in response.content)
            self.assertTrue('href="/informativa-cookies' in response.content)
