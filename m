Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F30606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=li67hUiQ;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=h03E+USn
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C001F60260;
	Wed,  2 Dec 2026 11:31:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C001F60260
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207495;
	bh=Vcwocte9DRf2J1GqL06YNXxPKpR491IutEsvAoUWaPw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=li67hUiQFW22xTUe1v28U/4KFAH1ChmVMp81aROCljJ1VR2vnXuwSfDn2+yJJ3GGV
	 EdWLHQ5FH8cQQtzCyvm0r/s19WQquNhQfKEvlfpV99C3gAI0oARq36j0pQKIg+kXWF
	 ZiD6ZdrEpbDgDXkSjl2E9X7kAA0Jsf4ofgmMYj2w=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 342CFF8061C; Wed,  2 Dec 2026 11:30:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A730CF80612;
	Wed,  2 Dec 2026 11:30:50 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 044D1F80580; Tue, 24 Nov 2026 19:23:52 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795544631;
	b=KmxiOmu3Ubjy+NV+Z3ujY7Mv8AjRGuUj4IUCGWeXaJxHFi5F/0obXrW/ODbB/bbjbImQ
	 ownFoT/wMI0DAtD22fd5sZouUs2BH1meVYGfd9Zn3lBBrqsRyF/4SE0MlzF+GpqwZOnrT
	 urWxkYNSkD8zOucfQdMGM38/ntSvxSFMZ98sskKBS4aVZi9wf7eW0Br0NhoLcq4K5n+c7
	 s8crMyJ4n6ChPkbmOnFFtn1cEwTRq67CoVfy3OX7y1i8mtLNmp+5LV9UFdnlFkY9lRmuV
	 EGDUQe3y48GnEKEDCLOrbawI0/xfpwilQZvGOKHTS+qlVI/XhdDwJqI/a0kd5LHOdlQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795544631;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Vcwocte9DRf2J1GqL06YNXxPKpR491IutEsvAoUWaPw=;
	b=QagJ2SGRdV8YXV23muv7gd4KvPv8o0lbXLK6QDeCIheRsVPgfN4REihsY4y/z2cwBMvP
	 GL+RkWGmwmBZKsbhoeDI3Gzf2DueyXViRGeW6LD1DUiDmtfSB4rZH1IAV3BhU6h+mtbEU
	 OHU924GOldpGGZjjogESs5Hvjy2WO607jpMACL+elvKDAHKsZlZHY5MJxsDGMSH8fskAO
	 wywIm29SY4KyZkU0Cmp9d4m8UYPRrVtxdUv6YDQH80yEni1+3iHjNt01GHMHfDLTRuxpL
	 2sx9DXyh5QlpXAnexpf9O0RMyuAsPWzqMX3QsyZ94PMCdHIa1VV5/EiFu1nz0+fX5vQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=h03E+USn;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EBF30F8012B
	for <alsa-devel@alsa-project.org>; Tue, 24 Nov 2026 19:23:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EBF30F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=h03E+USn
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so46649825e9.3
        for <alsa-devel@alsa-project.org>;
 Tue, 24 Nov 2026 10:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795544629; x=1796149429;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCk6ZTxAnJNEApSswc5qcCNx/hSfuBl4OHBopATiaqM=;
        b=h03E+USn2dyBO/XfVpMtq6gRVa4pLjrRWybPKHQG2TxWlD2BbT0ssS5NkJVGzo7/dM
         ezjMWP7A/jcIDoDGPKjuAWJpXyVef1245He5WxDrNLRn2j8HtDrTNFKokxfkPmmp3dsK
         JR/4bXdWZlSeDVDIMAJVmZ6fno1ujoG+eRIOKR1LWGqVGRInrgO0sWzWuB/zPY99sTWS
         qxKEIF4inxtOaPCxs85AsW5TjU3NfSo36/7BmRSmfBGE6s/I6q8UKi+oCKaArkgXAT1g
         ayKGDbvSiQ3OZP6OmWGjJRX/5rkVLHmCfSOc+2WdaLRIdrzjS/OXxj0ne8iiwEWAEtif
         jiag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795544629; x=1796149429;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TCk6ZTxAnJNEApSswc5qcCNx/hSfuBl4OHBopATiaqM=;
        b=OQ3tfALbc8S47WrBjpu+ckmctVKL3Uy45aXrj54J80O8G4z+N7kwn4hFnoQbOBLhJa
         5PDW3m/j/EJEh3+ggO7627me9sP7uN0pnBBPqCoakhA4+YtTKu9L57l7b28oWeXgz/Vd
         BKFVHYzuC5rLA7pbTWxzW1SL3Tqxp8vFyy2t76CvRmYy1DkT0mm3j99s7Ieomf6ijTPZ
         k33gih/iql+mJrfCtQz8RXAZG5vISghZhn93XmtTp0TsEm1F+SAeIK+AtL8TR1QZqWYG
         NcKZDPV9iW4/YLLXhURgfeiqnUnBLJjOYCfpqG2MOEg+n97xB9M9vMzBNeEpMngUuTfp
         EWjA==
X-Forwarded-Encrypted: i=1;
 AL+hErEb9wWfeWtaU/Q3qBPHVsbENG7651F98kaTkwkUQK8O9iOL368fxz8ISVsmodo4Oo31XDs9APGcyy3B@alsa-project.org
X-Gm-Message-State: APuU4Z/QchT9DecesNHUCqVR152j5FioEcJy5fvjiiWccu/qH0SdffwJ
	JajD2N5GBnxg5xDLO3FJ4lDT9JgV/7lLiCXiSINSQhj9lq5Xq4lWPOxc
X-Gm-Gg: AZFdTZcoqdTVFUWSjwT3sQM1HH6N4QY58M9v4EPK2kToBpFqOLnlwgG8xtF1rOxTonT
	C4OxwH/zNIT5PnI+7r55IVdPBjC2TT0HG5pnfmEMX4ZGEH1TlStTI62ZFYNHP/srmpXmA+sYK7d
	Gq7/khKEFSNmxOD1VID0DQB7M4GE0iHUYD1oPokqaFeEgb9iy9CS9QWEXnj+JwiWQfbJafYs9Y0
	eiXBcxoRjRQblyAij/9TzVur1zxOn8knvIjBwd9bHLua18wYYmrReDoZVgRf8sCM3ttWoV5FZ4s
	5Xu0yc3mPrcQTaA9gvGZactrCAdoJub3tn6uqJvI4ds1Td+guPdGepaxJvj7xTxlyIMTfBmJLUI
	sLIt8tdgIn2Fwvlt8vYn1gP2zPZGIH9AQu731/aHnj84TJW3lN6gRxrR5Kxw/Dplc+j9ChInufi
	loDXVD0bTFk2k4AtzUjnX+yw2yNcXETINsy2TGR4FxPPsvop4Q8SMfS21HX4ACjQ65FgXSOyxG+
	l69wihz8o+ST8bTSAjsmu57av/ifCP0xkca14pENDzhUK32xHLZMxBT2kWUC9OOc8Q7BtFIOQXr
	60xhIhoxtFeqDxr2ZQqcTLuK0wtZLE0yspkTSBAYV/Cfx2fwiBMzUKRQVPg6qKid7H/lvTZqOkF
	EKtJ9S4EHu988upwYhL+Ilw==
X-Received: by 2002:a05:600c:1549:b0:4bb:6a2d:b440 with SMTP id
 5b1f17b1804b1-4bb887e0699mr322583625e9.2.1795544628580;
        Tue, 24 Nov 2026 10:23:48 -0800 (PST)
Received: from HP-255R-G10-Notebook (218-135.dsl.iskon.hr. [89.164.218.135])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b8b7888sm29235049f8f.42.2026.11.24.10.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 24 Nov 2026 10:23:46 -0800 (PST)
From: =?UTF-8?q?Alen=20Ti=C5=A1ljar?= <alen.tisljar@gmail.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	alsa-devel@alsa-project.org,
	=?UTF-8?q?Alen=20Ti=C5=A1ljar?= <alen.tisljar@gmail.com>
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10 (board 8D22)
Date: Tue, 24 Nov 2026 19:23:29 +0100
Message-ID: <20261124182329.20428-1-alen.tisljar@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: alen.tisljar@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: FLNJGB2Y7PWOOOUNOPB5G3MQRJDRJVZ7
X-Message-ID-Hash: FLNJGB2Y7PWOOOUNOPB5G3MQRJDRJVZ7
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:39 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FLNJGB2Y7PWOOOUNOPB5G3MQRJDRJVZ7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The HP 255R 15.6 inch G10 Notebook PC (board 8D22, Ryzen 7 7735U)
has an internal DMIC connected to the ACP6x. Without a quirk entry
the acp6x machine driver doesn't register a card and the internal
microphone doesn't work.

Add a DMI entry for the board to enable it.

Signed-off-by: Alen Tišljar <alen.tisljar@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index f636b5ba5..9dcb98160 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -731,6 +731,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "8A22"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D22"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

