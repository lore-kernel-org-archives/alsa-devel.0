Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64123606A31D
	for <alsa-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=eYWTh56c;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=CF0E6j7z
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 29ECF601CB;
	Tue,  8 Dec 2026 08:26:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 29ECF601CB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796714826;
	bh=xlvJTNnz5RSh18mT192VUneH/B09NAX4zXEMvBIYuAo=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=eYWTh56cJhdW8ddMg9Yyn+Ztt77cKRmT5fyZReYnW2f5f4tGERU6qOMg7uW/oUfDt
	 cali8T53ACBCxVJuskUsE3VDUNBrvi4pzIEJo70hAZQbqC0Xbo1vTuvMGqWKVleImB
	 XRkYRDpiE41opp0kWOwfY48jnu9xRZ+hRDD/LBwY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A480CF80603; Tue,  8 Dec 2026 08:26:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2855AF80602;
	Tue,  8 Dec 2026 08:26:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8DB92F80538; Tue,  8 Dec 2026 08:26:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796714771;
	b=UxBKWphWwtha8kc3FMSfHWtQbxBhpAf2L+92Hza3FnFjpO4jCf1hlVr1hNoQ5DPEU1nc
	 MfsUxuUFcgzILNd/VMXcu2L9VqgfZYusj6WC988XLVv3BvFcjh7MwPJ5PKLx/3qCeX8FO
	 219dHuasXLUh/SBv+S/pkcqP0h+2xUUOLFd3BDS0o50snAv/ux+mQeReVKtDJZwH8/P5A
	 yNeGRnE9xtlGj9gCI3PSZe3vZ1B4ybQdbz0xHU/i88q4jI6zDTgFwJAFU9erdEF9bTba5
	 c+9WOdxI4tu6bvT6WXB4QTPr90PTE5pp9sIbc94kn7nNqTRY9b7t/IwhZUcSyzfrYxw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796714771;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xlvJTNnz5RSh18mT192VUneH/B09NAX4zXEMvBIYuAo=;
	b=Nr4d0xZhAfQRgfZiuuLxCM6utegCJfs2MhlDSutF0lkdsOnlbmxVqBwRXE3Orm8R1Pfe
	 V4/iQPJLWBWsIGRhZMnB66/efG7NuuxiDsAPCdTdURSyieDkGSqpXE2mEiJ7EdXfbVga2
	 +mshBkFGHLsi+Y38aKmWPtAEDMAlKqWJFd1DB/io05K67XKHSSJZXsqNaIPQjn1B1Abta
	 r7IYn/WQLykVqSDG+EOhTCvy084tJAATLBtghbcuajLiXBzuvkmQnxEMlr1F263H9FvJn
	 mA29G5K977bHPlainO+W0iAE0oqWulFdsyGh4sSi2B/QJoWcc5Ya4qgJyMf9QC+QWXg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=CF0E6j7z;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 7CB77F8026D
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 08:26:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7CB77F8026D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=CF0E6j7z
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B87PwwJ61654051,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796714759; bh=iZw0OTpcxYxKIaB7VAWbjGIG0jLnpF51YcoA2lKMGtU=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=CF0E6j7z4Rzof4jujoiMgtfHaOiqy9ZtNQtpSgLYtHir0dl5zMj54gZ+bOsLhnI8x
	 esHldjOvVE9+K8YHlipylu/yKJuk16xh6m8Q7lK0cmJilHieRKKMbMPHNFT5LDI2s+
	 WnHTygKYaHTORFLAP6f3PkVYqWxCETXPvH4nV1lnxTPU8rl2cvW2AZgtJ/1dVC/vH3
	 pPtVFvlsMJTwqGdm9srWwHCp2Q83oOFOdsOXNc5vDgnELpUWin1Le6eNhDe+AYR72Z
	 5Z/u9FumO7YLKJsVrLLSjPeKzTmUt6N1SOL0D8KTtK5d9w0nUCjclHHoTmgdbba0SL
	 hf7lRAOuQ7sxg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B87PwwJ61654051
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 15:25:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 15:25:58 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 15:25:58 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt712-sdca: extend settling time in PLL2 clock patch
Date: Tue, 8 Dec 2026 15:25:55 +0800
Message-ID: <20261208072555.3733015-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: OCAM5LSZFFPJU5PIXZLYL5YYYEEEZNRI
X-Message-ID-Hash: OCAM5LSZFFPJU5PIXZLYL5YYYEEEZNRI
X-MailFrom: jack.yu@realtek.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OCAM5LSZFFPJU5PIXZLYL5YYYEEEZNRI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

The 1 ms waits in rt712_sdca_clk_patch() are not long enough for the
root clock and PLL2 to settle on some platforms, so the DC calibration
can still time out. Extend the settling time for it.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt712-sdca.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d15b1563b9ca..d2ca67390b04 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -77,20 +77,21 @@ static void rt712_sdca_clk_patch(struct rt712_sdca_priv *rt712)
 {
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, 0x65, 0x0000);
 	regmap_write(rt712->regmap, RT712_SDW_ROOT_CLK, 0x03);
-	usleep_range(1000, 1100);
+	usleep_range(20000, 21000);
 	regmap_write(rt712->regmap, RT712_SDW_ROOT_CLK, 0x02);
-	usleep_range(1000, 1100);
+	usleep_range(20000, 21000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x0080, 0x0000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x001f, 0x0017);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF3, 0x0010, 0x0000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF1, 0x0081, 0x0001);
+	usleep_range(10000, 11000);
 	regmap_write(rt712->regmap, RT712_SDW_ROOT_CLK, 0x03);
-	usleep_range(1000, 1100);
+	usleep_range(10000, 11000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF1, 0x0081, 0x0081);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x0080, 0x0080);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF2, 0x001f, 0x0000);
 	regmap_update_bits(rt712->regmap, RT712_PLL2_CONF3, 0x0010, 0x0010);
-	usleep_range(1000, 1100);
+	usleep_range(10000, 11000);
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, 0x65, 0x0081);
 }
 
-- 
2.56.1

