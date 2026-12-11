Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3FB606A31D
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LTlSCJUQ;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DRDEavEh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C5794601DD;
	Fri, 11 Dec 2026 08:43:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C5794601DD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796975009;
	bh=oJSfEDKvKJLKhVvHY5P+v2cA9ES1kjDEaN722BZIHPY=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=LTlSCJUQCeGUzBHILJVMppGZnkh8K9e/XL3pWS7JGeylUcl8tQqbtLsdXaizZGVgZ
	 M8iojCeUPltXgfUsCRH3WhWE87i63u5jRV+f+pFicxtQaarOvemuN1SIEPY/ap21oJ
	 5JlWdIwoM1vZ/eTPzTUVEsxGkabOI5E+Ox9JTFo0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A91BBF806BE; Fri, 11 Dec 2026 08:42:56 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 76FBAF806C2;
	Fri, 11 Dec 2026 08:42:56 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C1D95F80537; Fri, 11 Dec 2026 08:42:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796974966;
	b=ZoV5GIjj9BJxUeMSK8oDi2amj3DScX4XyL8jdDfEF3YIywW0U1b/+vJQLv/y+e3rRjmi
	 uxYftxUGYRBX7qWYkQS+WOg/a/IaQL7l3o6oVV/Zm7OtwtieMnYANdkzc9EVKv5dUw5/V
	 QFJEz5wknnyjBYDIuX81RBfHa+LyBz/LohbT4R1LiPGjDzL6+yq6wg1bXymPkdew2QJVX
	 jsBx8YMSV+k0bQlV4V1U9fjvgZ2gnMt9ay6rbgwCwFfJQ/o/j3RGfmWxVPXMVs+gs0Izd
	 ybqAT2C8URffQ1R9EcJib3/tE/kWMu4WgCpBnCnQ7sCwFi02ppH9fOqcB9542YOfd1w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796974966;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=oJSfEDKvKJLKhVvHY5P+v2cA9ES1kjDEaN722BZIHPY=;
	b=n/RBqvpxNULPC0QFSPR0YQDeyZkhyUf50vXaLcZIYBMHhdVIVrfh9BwvnRKJoWHUzW5y
	 Ui4ZRY7Bz1FTgSoiY+PtgCpFSK5Igct/k1KNSYcO3O8SUST9WSqu3kSo8u+QCTHJn0Z7/
	 DyC4ql/YiDXepWiAyVBdsZJov3zyT1qqFywk+n7eoBq1bjYmG1C/GcuuC2RZZOsZbPwSk
	 V1jeJRoRX+5bkIaO1YJ9ZnKNOpp6H5kVS5bZ+UbF83urFUC7a79vD5VN1qQ20rEulcpE1
	 yqZRjYfPnlrJxsvfLgGiP/w8ZAS2te6UHo8Njb7OlL2JA8JtBAhSD7jT5QJBAo5ggCg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=DRDEavEh;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A0AD2F8001D
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 08:42:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A0AD2F8001D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=DRDEavEh
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BB7gUcS5158712,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796974951; bh=RA2m/C77PxXFpU1iT7nDcUQTi6QWhnF5nB6J8cdegp4=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=DRDEavEhnbWrAPX+v93S+och5bYqD3NPun5uQWh+5Kd2S1Brveu4JOG3Tm+2TahgJ
	 /YEYCYwyXHcIcTdXIifO9wPt+oxvEhn6FguTZEt921mgpG0PR3DbnHDTGFcGIDOzDn
	 V+et1EZBMJ7r4Yog+6o9tfB2xGrtA3opfeeF50lCx+RB3PhWX3Mr3ey09QprjX8/8S
	 lKJpqehI1kGT38Er/fHyDdZeUBhVwjgBm5WywZ3USjxGDGkOa6pkK/nlGWCsUF2L9N
	 Y649wAnUvsyx5AjFROZEK83nB6BFIvR6/r/9g1nQMx95RLf7M8G2bOc1yTuWKfUotp
	 9LfIqBcfFP0vw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BB7gUcS5158712
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 15:42:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 11 Dec 2026 15:42:31 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 15:42:30 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Fri, 11 Dec 2026 15:42:30 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt721-sdca: Disable HP impedance sense on shutdown to
 fix pop
Date: Fri, 11 Dec 2026 15:42:23 +0800
Message-ID: <20261211074223.4190855-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: Z374PC73R6CHRUXXZHGDZACGHOP2EYNH
X-Message-ID-Hash: Z374PC73R6CHRUXXZHGDZACGHOP2EYNH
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/Z374PC73R6CHRUXXZHGDZACGHOP2EYNH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

A random pop sound can be heard during boot. Avoid it by disabling HP
impedance sense (BIT(10) of RT721_HP_AMP_2CH_CAL1) on shutdown for
RT721_S. The bit is enabled again by the initial settings at the proper
time.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt721-sdca-sdw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-sdca-sdw.c
index 9e2bfb408805..714d3aca0132 100644
--- a/sound/soc/codecs/rt721-sdca-sdw.c
+++ b/sound/soc/codecs/rt721-sdca-sdw.c
@@ -488,6 +488,22 @@ static void rt721_sdca_sdw_remove(struct sdw_slave *slave)
 	mutex_destroy(&rt721->disable_irq_lock);
 }
 
+static void rt721_sdca_sdw_shutdown(struct sdw_slave *slave)
+{
+	struct rt721_sdca_priv *rt721 = dev_get_drvdata(&slave->dev);
+
+	if (!rt721 || !rt721->hw_init)
+		return;
+
+	pm_runtime_get_sync(&slave->dev);
+
+	if (rt721->wf_id == RT721_S)
+		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_CAP_PORT_CTRL,
+					  RT721_HP_AMP_2CH_CAL1, BIT(10), 0);
+
+	pm_runtime_put_autosuspend(&slave->dev);
+}
+
 static const struct sdw_device_id rt721_sdca_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x721, 0x3, 0x1, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x718, 0x3, 0x1, 0),
@@ -601,6 +617,7 @@ static struct sdw_driver rt721_sdca_sdw_driver = {
 	},
 	.probe = rt721_sdca_sdw_probe,
 	.remove = rt721_sdca_sdw_remove,
+	.shutdown = rt721_sdca_sdw_shutdown,
 	.ops = &rt721_sdca_slave_ops,
 	.id_table = rt721_sdca_id,
 };
-- 
2.56.1

