Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6642606A6AA
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Ys7Jc89N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcj0HJVo
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5C3EA603E8;
	Wed,  2 Dec 2026 11:38:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5C3EA603E8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207942;
	bh=ASyLasEqzIx3UosyNUzyukTmpV1xGgCV1DjN4qu0dNk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Ys7Jc89NZLJeVAX3S//wKCUdZlyQpwtmDHq1E+viIpJtawQ3iUUHRSNt7aNgWqdN/
	 LK6OFvbSMLz4thWi3+HpecdhoIwHUuQ5wEtrFWsWwZOelJG84OGLIlZZABo6uaBaZE
	 L4ebb0uz+26Ubd2uGcjdnvPMfYyKuWPJdeGQmnoU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28FA6F89782; Wed,  2 Dec 2026 11:33:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8A756F89786;
	Wed,  2 Dec 2026 11:33:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C031FF80538; Sat, 28 Nov 2026 22:15:36 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795900534;
	b=guze3yefLctNHOgwe2CW6tvicpdijgz8duAl4WUXXA/I+yVy4AMNXYsazTg/pvh1wDsH
	 Du6FTwrmfb6Hm6KR9PGuVE8uCggi74P/6lUdJQjVBt09gQ7ZriBoQakfAIuwsmQY+INaw
	 sZ0MW0BYT379eBAGjsGayVGCbXQJTYKi1hGwCXg0eQ72g+YK8ZHr7IOP2xmC6I+FdlGlM
	 MW1Emwovg/iHb857w3ncNnj1MeGve+6z1Zne7pYc6DE4G2LWerWevT0xWC9olHxdxmkZW
	 SuoxI0HS4Y8L7d4z7YxFhtcs/rUPZ3DGoFxNycB9+lFxiUPP4T+jeHscF9V2VpvlpWw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795900534;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ASyLasEqzIx3UosyNUzyukTmpV1xGgCV1DjN4qu0dNk=;
	b=kfOj2RDQJQbR+ogSoqqRGZI4bfcpbXEHZD6VJNox2TSpIs9L5PfUiBtace4w35dahVJ+
	 KjhrBSvxuATUPEbdJPAXRuKnY51gEAQYnwhrS1+izmlQH5BmlY1D6nGLlJMS6BMhQUte6
	 Wrp+KjKPWvPadr8SsL4WKpg18MwpK7UTL7NWfEVuj5XyoudJhMqWP783Njib29PvWhKTp
	 Jd/3BzHasI7wpu7oCPS4EU/1P+J6af32Twwo4z8ACkqXMRTEVf2lq1lrC5mlBk/qKovHi
	 mzAUjZjPgmWEgUJz06lY5+tyZZy9uhgvwmQRs5eZT1+FTzcp9c1yJOkNlyeqigC6HjQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=fcj0HJVo;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com
 [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4C292F8024C
	for <alsa-devel@alsa-project.org>; Sat, 28 Nov 2026 22:15:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4C292F8024C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=fcj0HJVo
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c10dc41270so9598191e87.2
        for <alsa-devel@alsa-project.org>;
 Sat, 28 Nov 2026 13:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795900532; x=1796505332;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tui/0Z7p1h/KG4oDCupAMqBkGViqg+VMyn7OrkQZVYc=;
        b=fcj0HJVo96pKXq7zd9JJ/nbyfyLfJwvSZRzCgBELcikArmdRmCal4II83eEDYt7nAv
         lnrLfYuvEkQAd3gkDfV318tDIMpXEpc41B2HIsnzV/3IlCRFj7u16Xsv7XpG/kV8YxV3
         mXpqS2XA3bsPvmooKc6qjVk9xrYTJAlOKHlQ9BZO3ZVdEiDLBhjAR5cQ8BBRM7jzV7Bh
         8Wn1tc9aTJWouYAB/qkGIi3xNDVZZVcUtpKWgQTT0iEXV7BUMomeJ03c7lC4XTwshJSk
         4GWsyriiYTSupvXe3AislpqEyAkT/Pds0SoCQnnAbWATlrUgmCmiK0ML+d488CfcfojJ
         4jjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795900532; x=1796505332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tui/0Z7p1h/KG4oDCupAMqBkGViqg+VMyn7OrkQZVYc=;
        b=Y4PL8+tPnqu5eHuFCta7wRdPI3udA2WqC8enZQFbiwvJZQbZVr1YM+p403TCqkyK8W
         wn4HtEdg8nXcqiR7fIVsiY7WUBjxWo+KsO6ZVEWMnK1YqxPlyTOkO7hsMmUW6fa/PLKk
         rJyyTk4r93DMKtAdoZB6++h/H385kza45pPfU+QCUjy36QbUwQ1euxijsoDEn1ScCuQT
         MAgHaCfr7f/fb/PrJbKbVUshWBbylZOfFIQ0SecH/wRuWy61u58rGwNYIT9pT74xVCQF
         OeIJOiP4sTCQq/YLBoHXjGvL7l9JfSDxvDv33EDUKsvRTckEPfj5kkUO2UHGvzrT68A1
         cBAw==
X-Gm-Message-State: APuU4Z8Vl5n0qWDJTLm9kw7VxrvWxKOKC5XGgojWf8fnH+YUhDMwnyZh
	2kAbPsQb5ATJG4rNsVFDqPxub/zhRZNZ9pDFfdEDtMqqTkreVGLacUDJ
X-Gm-Gg: AZFdTZc6L+R/UKrkhr3AUf320HlgMmUsM0908rqWNXnSe0UJdrFwiVlNY8Eun8gCvyn
	hX6zos5q0fV44YFw+uIQLw4BF0dhzvqmjLx4vvwW0pwPW87GpTHaVT6wbgqXmi5xqQFKpd7osqm
	kjSH1K52LORgMO1MBhrD7XlhGkEiXxpqzX6dBgNag4lSXjmGLGMNqETizpFPz5xFwkrhlBKJmeT
	4aqLCnko1kdLiQh4cWK1x7zo5s2ZZ5hrdRFJTaoDhQXbaKSFyayZ4Kj2tG34n1p5ITFaQfq4GJt
	IcxazktnAaFgmp8jNh6WnD5aMtuRAQqBz+Vg1rB5tnJvNxmb73qqSAQRkd1NWkVexL48AOdEhlA
	iIh6fNaY7863FaMDot35x/EBgAoG4CEIscBgisWWixDEZcLu8afTwAEh1qKtWsAzDymDxlBHC3b
	8NLZkv3N+trM7jjW+oEAN+NJxazvlsuHdtRakGr0c6vr/zAraChYgwuoGH5wTe5bnr09kkGZGrz
	vVFZ5Hdcrs2IMsrjO3KB8YDlPAUh5Ku1uJpJ874GzYJs233aKt+d7rBQHvTYGFmfOxzotXAVCEc
	uiC9otrQuYgbWJxK+ereXYJvy1mWVD4dWSFVhDqMl68Nklw=
X-Received: by 2002:a05:6512:31cd:b0:5c1:4d49:cd70 with SMTP id
 2adb3069b0e04-5c1bc7c9f8bmr8613387e87.26.1795900531551;
        Sat, 28 Nov 2026 13:15:31 -0800 (PST)
Received: from alexanders-laptop ([46.32.81.58])
        by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd04451csm6908977e87.59.2026.11.28.13.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:15:31 -0800 (PST)
From: Alexander Selishchev <alexanderselishchev@gmail.com>
To: tiwai@suse.de
Cc: alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	Alexander Selishchev <alexanderselishchev@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion
 14-dv0xxx
Date: Sun, 29 Nov 2026 00:14:55 +0300
Message-ID: <20261128211455.6085-1-alexanderselishchev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: alexanderselishchev@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SGBRJV536LY4T3E5CRKSUKUOZJ4KDRDW
X-Message-ID-Hash: SGBRJV536LY4T3E5CRKSUKUOZJ4KDRDW
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:12 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SGBRJV536LY4T3E5CRKSUKUOZJ4KDRDW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0087ur (PCI SSID 103c:87c9) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 5c3b383bb..f58cdfd04 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7837,6 +7837,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x87b2, "HP Pavilion Gaming Laptop 15-ec1xxx", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x87b7, "HP Laptop 14-fq0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87c9, "HP Pavilion 14-dv0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
-- 
2.56.1

