Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BA5606A32D
	for <alsa-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Aq2PxNNv;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VoCQojSp
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9AD35601F6;
	Fri, 18 Dec 2026 07:54:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9AD35601F6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797576903;
	bh=I08QmSGtUbAsghNegWUQKnCCrpcKyYQrbs2Pchu0UGU=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Aq2PxNNvXPzJXxs12HK+3yanhNbyeSwzpVSejEFZGtbA6S7+ULfY1AD8cCt/ywyCd
	 Ns4j9DdtX7Cllwgu6zQ9AvWdXn9U/s6ZDiTk4g+WBTSS18N78C6lLM14Uuer2f1ek4
	 jc3XgFyoz4rXHDwIs5WLoe9MKRZKfO2gtv4JKBzI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 61F0CF8061C; Fri, 18 Dec 2026 07:54:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2FCF7F8060D;
	Fri, 18 Dec 2026 07:54:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EF0ADF80538; Fri, 18 Dec 2026 07:54:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797576862;
	b=p/+6Z+Nq9m33FCTF5/RSBXEBtSiFeJ0vqXJe+e9UZcyiRdHwxsis3kvvdJ2bI0jRtTTP
	 cy/DFtGU2krvueStZEKk71HOD7Ul1vVy7WnauOKWqqxriekt51u8AkIx+evfdntoDWuHb
	 V7lC05fDqeOu9akmVpdjKdCaFeouZWfP3BRqiVVLCli9xe7fSVSQiZgErLNUWreJv0nj7
	 pZ9wdXrMoOBq8Xg3Q5fT91fwwb0qxJdd/80ECPCeU3KnL09QKhDLTR9qDPs+sNLhZfkyb
	 HmrPuDK8dZWeeFayxZnQKkwnWwhdsj4jN/Q8uM00kPiQSpH7aateAG3YL2G47X4x1Kg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797576862;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=I08QmSGtUbAsghNegWUQKnCCrpcKyYQrbs2Pchu0UGU=;
	b=Fg/T0V2W1XgAEz0XYMVI2Hgt35Zw24Vge2OMD8CkLdGHTVihoEatgrTHTJdR8zhylGUN
	 Gs6V9msBn9TdTDEWe3PuMBqtlDWj71QDR5Vo9yGVuOxxWDpqEFSejC3HT8Gypr0Yj+HEP
	 DB5jKeWkQFGbbMuk155d3cnhP9swvM5s7h5sobnnxJga7RoFP0H4ZbfdpLUpG/PyVmozr
	 yqkNMtpKEOmWjmDCQMI1o0v/XRgXQEnflqfmM9o4jEfNkHv0GcDqkUDrt2C9XdFEH5GnN
	 0O2jE1fmIOEe5+j2aB68FLg0pje6N7Pp285ddA+d977PBHzojF12HR6cVW2Rn2KXGrQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=VoCQojSp;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id F3D83F80518
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 07:54:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F3D83F80518
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=VoCQojSp
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI6sA8y92302771,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797576850; bh=RgqMmB0uB8XUwFlFmDLnBjvuDjsJ6N4nJhaGRawW0fM=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=VoCQojSpKBYd9LmaC5iy/fep+DraR+SlIsr9j3n6BLtL2T99CIs8OBdCcalVi/eqD
	 HoaP+3NWj65ptIIgGFKZTQk3b4L2gxYY7A12epPqHc/Ut/i/yNc83xzVWyPt2BUevV
	 ziIwriryOmltIiWHmiaLFMbVBH2RcqYpcRx6ljFLmwxyZexNVudr3/F9C6YL5c1OV9
	 RssF8hC7HoLeIR9OpK8Suet2R7peQp1GcwIvpY/20rD3Uz2bOTf9awVJl/5WS2iQg/
	 CfZnvazN8ve2m1d+mOtay9alUJkg3QsiB48c08KiLRSj4TQ2kQhSnE2fdUiC1wu97N
	 nAHrdti53RYzw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI6sA8y92302771
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 14:54:10 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:54:10 +0800
Received: from sw-server.localdomain (172.24.54.4) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:54:10 +0800
From: <jack.yu@realtek.com>
To: <broonie@kernel.org>, <lgirdwood@gmail.com>
CC: <alsa-devel@alsa-project.org>, <lars@metafoo.de>, <flove@realtek.com>,
	<oder_chiou@realtek.com>, <shumingf@realtek.com>, <derek.fang@realtek.com>,
	Jack Yu <jack.yu@realtek.com>
Subject: [PATCH] ASoC: rt1320-sdw: Update temperature calibration setting to
 fix no-sound issue
Date: Fri, 18 Dec 2026 14:54:04 +0800
Message-ID: <20261218065404.1078047-1-jack.yu@realtek.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
Message-ID-Hash: G36GEWY7IBPHUP2YY5WLKAD4J5LBGD2Q
X-Message-ID-Hash: G36GEWY7IBPHUP2YY5WLKAD4J5LBGD2Q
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/G36GEWY7IBPHUP2YY5WLKAD4J5LBGD2Q/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jack Yu <jack.yu@realtek.com>

Update temperature calibration setting to fix intermittent no-sound issue.

Signed-off-by: Jack Yu <jack.yu@realtek.com>
---
 sound/soc/codecs/rt1320-sdw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/rt1320-sdw.c b/sound/soc/codecs/rt1320-sdw.c
index 9c6c3c203cfd..c7e0e481a12e 100644
--- a/sound/soc/codecs/rt1320-sdw.c
+++ b/sound/soc/codecs/rt1320-sdw.c
@@ -816,7 +816,7 @@ static const struct reg_sequence rt1321_va2_blind_write[] = {
 	{ 0x0000dd0a, 0xff },
 	{ 0x0000dd0b, 0x0d },
 	{ 0x0000c570, 0x08 },
-	{ 0x0000d471, 0x3b },
+	{ 0x0000d471, 0x39 },
 	{ 0x0000db00, 0x00 },
 	{ 0x0000db01, 0x00 },
 	{ 0x0000db02, 0x73 },
-- 
2.56.1

