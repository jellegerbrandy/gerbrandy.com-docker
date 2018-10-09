import os

from Products.Five import BrowserView

from Products.LinguaPlone.browser.selector import TranslatableLanguageSelector as _TranslatableLanguageSelector
from Products.Five.browser.pagetemplatefile import ZopeTwoPageTemplateFile



DEFAULT_LANGUAGE = 'it'


class BaseView(BrowserView):

    @property
    def portal_url(self):
        return self.context.restrictedTraverse('@@plone_portal_state').portal_url()


class RedirectToLanguageRoot(BaseView):
    
    def __call__(self):
        request = self.request
        response = self.request.response
        language = getattr(request,'LANGUAGE', DEFAULT_LANGUAGE)
        url = os.path.join(self.portal_url, language)
        response.redirect(url)


class TranslatableLanguageSelector(_TranslatableLanguageSelector):
    render = ZopeTwoPageTemplateFile('languageselector.pt')
    
    @property
    def _is_anonymous(self):
        from Products.CMFCore.utils import getToolByName
        mtool = getToolByName(self.context, 'portal_membership')
        return mtool.isAnonymousUser() 
    
    def get_languages(self):
        ret = []
        anon = getattr(self, "_is_anonymous")
        langs = self.languages()
        if anon:
            return [x for x in langs if x['code'] in ('en', 'it')]
        else:
            return langs

