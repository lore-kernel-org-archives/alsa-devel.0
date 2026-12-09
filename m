Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918E9606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=YXk76ICH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMMoEQVZ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2EA5C6022E;
	Wed,  9 Dec 2026 23:11:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2EA5C6022E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796854297;
	bh=+jzzR6CT1Rk1sgeqitZazerC5FLa6DBBPMX0E/WDjQ0=;
	h=From:Date:Subject:To:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=YXk76ICHJ3yGZ53YQb5687AZBNHEzyb1Ev7HQJtbfKI0+wWrHxnKjZ98bhV2UJv/J
	 S919kWNJ53gUK6OpJKK9fa13rHGVh00NGhLFeSnKbCS/BSwfIsemF1JZgRN0x2YoNi
	 IYrnEZXza+qKm9m3IwnThRjdWTlwiYZQXorCETCQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CA3B6F805F3; Wed,  9 Dec 2026 23:11:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 30D83F806C5;
	Wed,  9 Dec 2026 23:11:04 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ED3FEF805F3; Wed,  9 Dec 2026 23:06:13 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796853973;
	b=RSc9H3Vj6EnxwwmDIv2ASxUkLdo0zEo1JGlNeOLRI4JglWrg8Biylkx+aXxmUFPUmFV/
	 CtTTEZH5LEd87j4zI/gqzs5gQ5NwY+r93pMOh9gZT/ihvgdZdkvP6IsAk0naj+Vm4M+EQ
	 OlhEWYCEUBk3YAF9OhpxMf1n1mZlNL3VRRFuW6xAUDW8aES08FCsWOCxcuwYRhqyhUc7Y
	 Rfj/JkqB51E+rVmmXMq1Y/ICzXPAycNsKfT+01OMXMpptsnyuSSNGl+oio5LwL+Je9cSL
	 qxk3DEDIAtksbLHVdvJ9oGN+kBPe2mGrxEqNQMadPTtMy5kQI4vmrivhmhNjrk2xG9g==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796853973;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=+jzzR6CT1Rk1sgeqitZazerC5FLa6DBBPMX0E/WDjQ0=;
	b=hQZaef5hXwiU4ZPLULklYjGZEuffMn+ewFv9paQj83QfgYHot2fVLDDCnlO6C5xWCvAe
	 qp7/b3gqsVCS5exhCJ76j60LI/O2jaGycdpZcr7bGwMH87yg8K0g0zjrvh/X3mHBW8GsV
	 GE/g5+JfeGwKAbmdln9uo7cGqvJIKU7heforkYgiDqLs53kRVC8/0KiM3syBPIvxnAign
	 TqSQm1Y8G9Ku+ZX5HK+J9q8fr7xo6Uh6bBIfrRNta1PeP1E+/VRfjOenoHCh+FTURCJ1p
	 elPyz6Bl7N90M5KPu2W8sG9LqGtmSj/v36m9MjHxWeMaF2MUmfv1tAWWLyUcLzaVndg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mMMoEQVZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 3A53FF8025A
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 23:06:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3A53FF8025A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mMMoEQVZ
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so9243595e9.3
        for <alsa-devel@alsa-project.org>;
 Wed, 09 Dec 2026 14:06:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796853971; cv=none;
        d=google.com; s=arc-20260327;
        b=is+OG0q1zJCaISa8wilQHdIGq4cTwq2ZwCqWHQ9hqksXv6dn8PRncVEqPrj2VzrfgB
         ba966a5F5M2gqlQKw0ynHsYPmBliG3c/eO18IB6NNgogLtfbWPmYvFV+2d6OoOehtTiE
         sbl3/6yEqXJgQnaCnZaogfZ0vM4D4bpmkuKBjBnipfPLA9QVHRm5wDeZyeN345SC7f4v
         tSuAxMUMvJFZasJdPEof4Lf2n1VpXNVUODuHmD1VqyHCQ2R0giwmliY1kt0MyX4NO7NM
         tdc2DVEgFB5NI3/xuVA7juDrBJcIsmE9Eby5XtEBdt4/SNDAPmhvyP2av2nShs76E7rf
         nlvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0x8JdGBS4/Ff+kE0vAt/Qb54viDdDFsxqVq3/LymR58=;
        fh=JZ/S8OcThY4VVJJNHjkqjt/aK7LdpVSL9pTh5LF++Z4=;
        b=gvQMfdpNnEIGIUinCZRhNua15g++ciRhyk6NubhAYGVBKoUi++Jvx/BgOskAO+2mbh
         aXM1qtjGkcZByKj2mfUpyDPMiNGQOl5N95v96R4t5NnrPuA3AVT1rlvnYHRTQqabLS6b
         tYAPwL1lKXXQSLuEeGuWpY/YL0T9tiewKMAn5c2ehNJCbGJ3UTfB7K3zBSblDm5sEwNo
         9Kpok5CLUO40eb4fiB2d+LHIq7lVzcjZ7Lxb3pYG0Kl44ChnJQoYYlZLug/AAX0bzbzX
         BYx0kMeSxnrDdqXm2eeCvohLbuzaCUVflmrp7OIr6A6O5Vr6jjho4YhEjMzclGReEr+Y
         XZjQ==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853971; x=1797458771;
 darn=alsa-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0x8JdGBS4/Ff+kE0vAt/Qb54viDdDFsxqVq3/LymR58=;
        b=mMMoEQVZgRSO/JwV7lXXzrSTQo3ZDmsb//afVbBCMZOUkQ9Cdl2szJ6RiUOQpbOnZw
         8KexTSTHtE5vJDphIHy1uX8R96xKSWiFAmuZ/eaUU8+2WcpvdZ+tiJn7t026aKauJhTA
         mhzbqgKuZhd2UHSvg+r1LKqVbv06dTkmprDCXtNY5SZwnIJ4u3zidk0qiJGjX19BoF0S
         HVZ6U1yAJOOjb3D6eaEhN/fXBqa6LC8vdsah8NYpNDDUh+0oO7b4ewzpKIjxnsJ57QTa
         l2MSagkYloOBrWwPYZ8cFCC93oDyeBFSv4xA6XpMkRO5O8gTyCYBQHvFJDlAiBoNGmNB
         rcug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853971; x=1797458771;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0x8JdGBS4/Ff+kE0vAt/Qb54viDdDFsxqVq3/LymR58=;
        b=YK/OJxtcRlYTK9LwnC3yANYGvwXBDqwyqjQViW/IJfuhVdEbx2tRCOtFVvKOQuH5BH
         ZThnFdIMxlrNJu479YxlqSdQEbQ9C1Td3FSc53azRSYWGizPhnYHxWmkItPN4Aj8OIMH
         1HK7Eh4rJGpsfmAi4Vc1f0JWB7G9dMGG13VLvDxY0OMi6GJuE9exL7muJZlg49mVWH7Y
         BP8g2TU8Y3MrPbrNZd2W/Uxj8rnNEOfVb005QhMI0w5/MNTr1eNvjVwJ+NzLp0q3VgFW
         pS3/NgKxtN1Jdk+2nkbRcAco29jVn1tubN9ZY3iipqHc6+Rpx51l5cRQfmQzDOz6A4DQ
         YuZg==
X-Gm-Message-State: APuU4Z/knzTKsPwQCYSpWaD1htt0RJDpKqsaF1xGeKz/0QZtVY0+rUqj
	XiEePKeJ+29XJ44RAwjmTTRpnZ39gBxxPznpFP3tqszDCh11TRSVmBqpgHsuBhRoYn8uv9cg/bc
	g8KnS79f4r9A7VcR49GzkQ2AfMVfF4TA98INQ
X-Gm-Gg: AZFdTZcK7rn5iZ8wyjX+Dt5yZWF8G8GLs1y3reuTCUaa/W12r5naJOMvB3f5zB87OS2
	0EnJ0qrkX1Xp/mv1gpBRUDLJ4UIsI/6Gql12PV4Kjr/a8tHumpTAQJhpEtzwROK9qSxm4vL+iFI
	o5h3zDEtp1SIsD8twqyBaBkgmSJ6dRGTMdKXpW2UBlAdHAv/RVNfE9npgrORIFBrgfRkFi8F+WI
	kPYbQw3NHM3QGaXIhOsTXahycLEhlOlq/GMrexk4FNZ6O4/eLtACX+8++Spx1Dq07L+RrAH6VrN
	VM6UM0/xtBJc1J5X7Jl4EUOBv+Sdnfsslx2GfwRr8w2pKeN/1ezYu8NynTK2qkNljXO5Je48cgE
	tEpN7lBDrsyXSxvuWOfqCsxiH2B1QeDR4AtB40w==
X-Received: by 2002:a05:600c:19d0:b0:4bb:a5e1:7497 with SMTP id
 5b1f17b1804b1-4bc0ed3ca30mr73773765e9.32.1796853971059; Wed, 09 Dec 2026
 14:06:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Core Developers Software <coredevelopers@gmail.com>
Date: Thu, 10 Dec 2026 03:35:57 +0530
X-Gm-Features: Aa3M54q7BhDeG6XMScfotXktQkoT9yoPwRalehxKDSyKGTNPA4aoyqtND60zbb0
Message-ID: 
 <CAGY5eurPhtDVqWT4DOdu2NotqFQ=AjDidmOL1ixLYokPBp435Q@mail.gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Add quirk for Infinix ZERO BOOK 13
 (0x2782:0x1802)
To: alsa-devel@alsa-project.org, tiwai@suse.de
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: coredevelopers@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BQF6UHMPFIRGMTTO5BU4ATDQBPHOKL7P
X-Message-ID-Hash: BQF6UHMPFIRGMTTO5BU4ATDQBPHOKL7P
X-Mailman-Approved-At: Wed, 09 Dec 2026 22:10:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BQF6UHMPFIRGMTTO5BU4ATDQBPHOKL7P/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The Infinix Zero Book 13 (ZL13 / ZL513) with PCI subsystem ID 0x2782:0x1802
uses a Realtek ALC269VC codec paired with a quad-speaker setup. Without
board-specific coefficient initialization and secondary speaker pin (0x1b)
enablement, the internal speaker amplifier remains silent.

Add a PCI quirk for 0x2782:0x1802 that sets the required ALC269VC
coefficients extracted from the working Windows configuration and
configures pins 0x14 and 0x1b as internal speakers.

Signed-off-by: Girish Garg <coredevelopers@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c
b/sound/hda/codecs/realtek/alc269.c
index 000000000000..111111111111 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7250,6 +7250,40 @@ static void
alc269_fixup_infinix_zero_book_13(struct hda_codec *codec,
        }
 }

+static void alc269_fixup_infinix_zero_book_13_1802(struct hda_codec *codec,
+                                                  const struct hda_fixup *fix,
+                                                  int action)
+{
+       static const struct coef_fw coefs[] = {
+               { 0x03, 0x8000 },
+               { 0x10, 0xccbb },
+               { 0x13, 0x0053 },
+               { 0x1a, 0xc120 },
+               { 0x23, 0x0021 },
+               { }
+       };
+       static const struct hda_pintbl pincfgs[] = {
+               { 0x14, 0x90170151 },
+               { 0x1b, 0x90170152 },
+               { }
+       };
+
+       switch (action) {
+       case HDA_FIXUP_ACT_PRE_PROBE:
+               snd_hda_apply_pincfgs(codec, pincfgs);
+               break;
+       case HDA_FIXUP_ACT_INIT:
+               alc_process_coef_fw(codec, coefs);
+               snd_hda_codec_write(codec, 0x1b, 0,
AC_VERB_SET_PIN_WIDGET_CONTROL, PIN_OUT);
+               snd_hda_codec_write(codec, 0x1b, 0,
AC_VERB_SET_EAPD_BTLENABLE, 0x02);
+               break;
+       }
+}
+
 enum {
        ALC269VB_FIXUP_INFINIX_ZERO_BOOK_13,
+       ALC269VC_FIXUP_INFINIX_ZERO_BOOK_13_1802,
 };

 static const struct hda_fixup alc269_fixups[] = {
+       [ALC269VC_FIXUP_INFINIX_ZERO_BOOK_13_1802] = {
+               .type = HDA_FIXUP_FUNC,
+               .v.func = alc269_fixup_infinix_zero_book_13_1802,
+       },
 };

 static const struct hda_quirk alc269_fixup_tbl[] = {
        SND_PCI_QUIRK(0x2782, 0x0228, "Infinix ZERO BOOK 13",
ALC269VB_FIXUP_INFINIX_ZERO_BOOK_13),
+       SND_PCI_QUIRK(0x2782, 0x1802, "Infinix ZERO BOOK 13",
ALC269VC_FIXUP_INFINIX_ZERO_BOOK_13_1802),
 };
