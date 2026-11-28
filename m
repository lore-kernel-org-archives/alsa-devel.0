Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392BA606A330
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rRfF8mvU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fa4GRcVJ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 16943603F9;
	Wed,  2 Dec 2026 11:39:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 16943603F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207965;
	bh=pEvHYQG7ylFtlW+7lKqeJceBi5IGNn+Drhi2DeQgLSc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=rRfF8mvUjfPIZFCMons1KGJdyKjgMB6ew3iNkIB9p/lriggOqm9fiHnuzJAelYS/L
	 9dXa8H1rRlbE34d17jiTLqhZJIdAjtuuRv+5HaQS1CK4oO7TNOA9M9yo284EUFX8lv
	 2zsxSEAp9abte8NxSMYpntds7/vo7sGyoF3SUAOY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8BF27F89797; Wed,  2 Dec 2026 11:33:40 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EC8F8F897A3;
	Wed,  2 Dec 2026 11:33:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C1EE0F80538; Sat, 28 Nov 2026 22:56:16 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795902976;
	b=dPzem9AT9V9Sz6aT4djbPH4tiSUCCZgVo6aBdyiF6axktTHG7eUEjux4rDdpgQ2P0cXx
	 hO39W0ec75v37enYAKyTAChBMsL3anndppFsa3EGkyxalIyfH+ktV40L+H8nGr7lmL5aO
	 +xBF8W/3u6GEYzXU3CbZzaihS6jp5O2fIddnEwBfl8ok7YjTVjJNWpsFSUM3yQEY+bpBm
	 kYf41lcrYq8dogxDKIRkq+taPQi5KQLqt0a4pCETbDrXNoyEAjxWMKQmuY4nKXWRTY0Wq
	 xDF5WceQHriyXztdNFZJzBIB54gQ78gzD5WDJ7qMLmSbyKKjltuVmRb5wRo0pMuuhtQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795902976;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=pEvHYQG7ylFtlW+7lKqeJceBi5IGNn+Drhi2DeQgLSc=;
	b=hiMDse32XjcYVUNxFaSkslTe5kPrO8fkpBMbOwmM5KchTBOks78V/cpOFq8UDmuqUrTn
	 DUQd54l0ookvr0ytTp8lqn83IIXOH8EvXe4e4IFrcGoxDe6vEot3ABOCb/KpOuoEp1sad
	 pGOwyMLlzVInSoGcWbrbOnJHyGP43jagvTtRAFjUM6GO0rFW38xlH4eKPczqSCk/dASRS
	 Uzf7Xtg+ezg+ePc5emnZx9i0mz1pyhMmjj5LoFNcYwnsoPOOgjxefzQW0Tsc+u+LPXi0v
	 DpdiNI5CAf730O1f2yGXci0ttyFsoqXlbNaeoP3SsdBQWJ3G+3jBE2zFt5N7jKGfzhA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Fa4GRcVJ;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com
 [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DB826F8024C
	for <alsa-devel@alsa-project.org>; Sat, 28 Nov 2026 22:56:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DB826F8024C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Fa4GRcVJ
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3ae0d0b9db2so85417051fa.1
        for <alsa-devel@alsa-project.org>;
 Sat, 28 Nov 2026 13:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795902973; x=1796507773;
 darn=alsa-project.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ICK0Q6n7PssUfCYCO4o3o/PaHAZgezLVxBqPuIGaIVs=;
        b=Fa4GRcVJATe7rbroUjLCnYX++SCudUg2zkafhFt193GX0ADFBqsZBOr6Cc1utokj7W
         FkFXHnniLY+2ZatRgnWC0WijM/kFmb8DOQ+qntVlB5730aEv8Ok5ESbUs+UbwpslOCl+
         GFxFlqC6i9/35xrVk3dtnH46tib+/0koG6T9PvtWv/os9P2o2w7UjkBd6SfLAeF0JTwe
         I32U5QLdkr8iYN/Mp0hobZ+Cuo1ZF0kAiNzUcy67OMNckYY76B4YeS98h9e5Zfcj7ZFY
         Qzt6ZGjSw449f84N8pqMMK8B3wj7ZPTrsxwYVdCiDWGSkKNr8DXPubDikM+372IDm6X9
         1gmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795902973; x=1796507773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICK0Q6n7PssUfCYCO4o3o/PaHAZgezLVxBqPuIGaIVs=;
        b=KkmWevPQWk8TgQWf+604E9W0gWFRVcgTzpsEZsFZr4jOfK0L8z8ZCMrdRoy70JPWTk
         812+vmb3NSjoSryQpZf3ZBpvB93nhUsXxiJKPbciBY7R242et5rfi+PddJrx8VUjkoG/
         YL02nUwJtehasqGhYaYKKFtWBNyyJeSt4/w4oAPc127TkkaBHI1hbWZq0NJtDMY3IUjz
         OcLZB3H2e6EsUZ7xdbFUoYKXN3tmEZjl4vhgiWy2NUyDoRiWU+y5XY5V6KK/iO2HH0d3
         7ztSEQqDxE9D1GWNLpV6srrWgo6MuztvPSY40J3IjMySkpA36OEpj+3LItZKGvYpYBpQ
         A27A==
X-Gm-Message-State: APuU4Z9u383quh3xO1OZ0HgEt9gAmAvknq+pRHOCshahxd/XkLIkK3fO
	l5eYokVEkkBu9mxj0Tao1fi+7kmn0Mwf575lUujkUWw2sPn5TK260Hqz
X-Gm-Gg: AZFdTZfl0CCd0rtuS2UEmTCcXSzR439HUYcc5uisFjPSIa+wChpPQcu7A73a8cfo0Qp
	pGoIBv+b/XZNXBOeKn9rSTB41a7h8pL+Mwazm8UQHHo+AoYo8TlnQIHMFf7BrrD7FRaYifTmFwE
	7TzgSYgv5ZMRHz7eoWEA+iPOP7YSLe+or3m8xQCHyYjxuKpL+i0mpVRiKQeAxLKa7Zv1F5uJ5am
	ynUNtt3ebD8JGs/L6Fe6IOa5HuHQJLGPgyuy8NLi/Y2KWSrF41iVDhKz7ZF33/k6/4oBjyQCrm8
	opI6L8uWlyc+q9NsL6JW6w+GuBBpV8R43PYjt/265xCirgpZpV3Hs5sxOGUYwLECKi1B6ac1j20
	GrURKzgy0rsKz9Iqmh4b/d6F4h6oIV0vGlI9nfjLR8YFXiDmguU212QQZ+2KV28Il94FJRgAmB4
	UdSwwafPd0h9OMr7y7r2Ip3bbcsHf4+3N4ZYxkP3zfQkcF0Jb+A1/GJfyd5daQsUFtGFpXsBNXc
	VE06XaHal667aOMG1W8RwIZ0S8cHlJfdnAJ5Boiefy8Q0wF0fLrHxKr2jP+po5y4DytRqIP+Nzy
	5O3ymGqmW0RaiTq2X3L8IO7CKRqA6mnOxIs1Nmrd1fj8i9ktDS9Fq8am7iB7j4snCIk=
X-Received: by 2002:a2e:b8c3:0:b0:3a6:70bf:622e with SMTP id
 38308e7fff4ca-3ae7f9d5b56mr84330651fa.4.1795902972930;
        Sat, 28 Nov 2026 13:56:12 -0800 (PST)
Received: from alexanders-laptop ([46.32.81.58])
        by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80525647sm74681391fa.23.2026.11.28.13.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:56:11 -0800 (PST)
From: Alexander Selishchev <alexanderselishchev@gmail.com>
To: tiwai@suse.de
Cc: alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	Alexander Selishchev <alexanderselishchev@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion
 14-dv0xxx
Date: Sun, 29 Nov 2026 00:55:44 +0300
Message-ID: <20261128215544.7127-1-alexanderselishchev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailFrom: alexanderselishchev@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: R4YCGLLLT7UEE6DHVQRZEQCSX4XXSUVK
X-Message-ID-Hash: R4YCGLLLT7UEE6DHVQRZEQCSX4XXSUVK
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:13 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/R4YCGLLLT7UEE6DHVQRZEQCSX4XXSUVK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0xxx (PCI SSID 103c:87c9) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.

Signed-off-by: Alexander Selishchev <alexanderselishchev@gmail.com>
---
Changes in v2:
 - Added missing Signed-off-by tag as requested by Sashiko AI review.
 - Link to v1: https://lore.kernel.org/all/20261128211455.6085-1-alexanderselishchev@gmail.com/

Tested on HP Pavilion Laptop 14-dv0087ur: mute LED toggles correctly with the F5/mute key.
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

