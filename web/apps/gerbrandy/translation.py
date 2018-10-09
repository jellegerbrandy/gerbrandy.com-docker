#
# copyright Gerbrandy SRL
# www.gerbrandy.com
#


from modeltranslation.translator import translator, TranslationOptions
import models


class PageTranslationOptions(TranslationOptions):
    fields = ('title', 'subtitle', 'content', )

translator.register(models.Page, PageTranslationOptions)
