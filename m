Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B72606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=diymTO3b;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=Dy5coJAj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9999B604F8;
	Wed,  2 Dec 2026 11:52:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9999B604F8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208773;
	bh=onLK0n7x16sP2MBysKZBl2flXPlDf8ix7tBLGtL//yA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=diymTO3bWXqGyWGJgGVBAPsEg22ZtYuKWhz3PCZY4i6iGFh9RGuvoeRZaQvnOG74n
	 oNeQXdhJxzytb8Pi/fGuAY3DaLYKiUeWTrhAc7yhZSLgt4YvgEAh28dFGeVtEOwRON
	 TwCwrcbzQHqqGFIQanq7ycmLwpdsGKqfOM1LqDXc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 939B5F89B95; Wed,  2 Dec 2026 11:38:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 0491BF89B9F;
	Wed,  2 Dec 2026 11:38:48 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CA932F8012A; Tue,  1 Dec 2026 03:56:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=154.81.10.142
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796093809;
	b=TLMUPJ48x6hXMIejUdrvUknLZeLvRodvCLVHEoUl5MXITliyknf7r/uyDkze0tEOIMqN
	 RPAPeASCWzallQx7m0wM0pFsRD39MkQzdxNzkjHx0DspKkX78iDRNtNsiWOT1mdlKocOZ
	 ZisuYVq1GdLdzGKaEOmM2GJym7j86ta6W3f3zGKUKdA88kzMqHhKeGguwjFg3W8aRCJEy
	 oR8MoxEY/ER76GqUAjMLUwn/rwC+l0C8JMdcb0Z0ZEXIuUG6ZGqEWVIeewfzYFyzmN3bn
	 oGMULEhgJ5X8ppqLWmhfy2nkMaocAlC74ouO12WltKwYpATMbGzojrQSgjldSzzGgqg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796093809;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=onLK0n7x16sP2MBysKZBl2flXPlDf8ix7tBLGtL//yA=;
	b=OG2hCIjD47X2q6xzSwIkt/TfZfBtSKu8PJuKCX+wXiAv3Vcp6Ppp1foWokX1OkU3CiJl
	 8aBBRcUNdxSN01RkSpYYrvJsaG+iKNcphkX7DDNQzYqRZd7l8INEF48QR/xNZM8vNG/rg
	 qcg9PCB7oj1AthLgoxBAUDtNjROJMdTlvZREaeJxmRGYhcgHdtcFKbY8Bb9s1rLKGM+19
	 vG53OA0eFqjTn6JPspbb5WIK6x1sFTPKpL2ZKR+RmUnF7u9kzPjM067xzDF7X3kVz28u5
	 mqvZkZur/bs5bSg0QtNpLRoZiqesoP4+tk26mejn6rU2mAcL4FWgzKsL4IATPMbUGNw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=Dy5coJAj;
	arc=none smtp.remote-ip=154.81.10.142
Received: from mail-m10142.netease.com (mail-m10142.netease.com
 [154.81.10.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 197D6F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 03:56:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 197D6F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=Dy5coJAj
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 569a2f867;
	Tue, 1 Dec 2026 10:56:39 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH v2 0/3] ASoC: add Senary SN622x SDCA SoundWire support
Date: Tue,  1 Dec 2026 10:56:33 +0800
Message-ID: <20261201025636.60506-1-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22f886b9409d8kunmbf374670ce5350
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEIeVkpCHksaHkhITRlKH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Dy5coJAjJ5lDE+/VeTQrZyH0RofgkzO52J+7XmXSvC8tTHXaAiCsxmUSMd769ChbzeA5a6DD3Z+Aw90yT3uAG1CSpwvSH8LZAlvkxJKEOX/AG/UKkUmrsQ2ZuBMkEG+aH8/SrRDwLIxqTp03l4PGZQw2mbduGDKaVe/LNgwasas=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=zJl4D9Qrqir5M0xCuymN2slbGok4WOejg/Ar6XmW9eY=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: KLFQHEXFY7U6PUFNE6T3TI3HPU2LRHCW
X-Message-ID-Hash: KLFQHEXFY7U6PUFNE6T3TI3HPU2LRHCW
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:50 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/KLFQHEXFY7U6PUFNE6T3TI3HPU2LRHCW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Resend of the SN622x series (same 3-patch split: codec, sdw_utils, ACPI).

The SN6220/SN6224 codec driver is trimmed and aligned with the in-tree
SN624x SDCA pattern: PDE via sdca_asoc/DAPM, no debug mixer controls or
hw_params attach polling, DisCo function init tables with a small OEM
fallback, and devm_regmap_init_sdw_mbq_cfg().  Speaker + DMIC only; no
codec jack detect (board HP mux unchanged).

Patches 2–3 are unchanged in scope from v1 (machine/DAPM hooks and
Panther Lake / Nova Lake ACPI entries).

Build-tested: x86_64, make M=sound/soc/codecs sn622x-sdca-sdw.o
(CONFIG_SND_SOC_SN622X_SDCA_SDW=m in local .config)

No hardware testing on SN6220/SN6224 yet for this v2; Tested-on will
follow when EVK is available.

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

Qianghua Wang (3):
  ASoC: codecs: add SN622x SDCA SoundWire codec support
  ASoC: sdw_utils: add SN622x codec_info and DAPM hooks
  ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire machines

 MAINTAINERS                                   |    1 +
 sound/soc/codecs/Kconfig                      |   12 +
 sound/soc/codecs/Makefile                     |    2 +
 sound/soc/codecs/sn622x-sdca-sdw.c            | 1873 +++++++++++++++++
 sound/soc/codecs/sn622x-sdca.h                |  104 +
 .../intel/common/soc-acpi-intel-nvl-match.c   |   79 +
 .../intel/common/soc-acpi-intel-ptl-match.c   |  120 ++
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c     |   19 +-
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c     |    9 +-
 sound/soc/sdw_utils/soc_sdw_utils.c           |  205 +-
 10 files changed, 2394 insertions(+), 30 deletions(-)
 create mode 100644 sound/soc/codecs/sn622x-sdca-sdw.c
 create mode 100644 sound/soc/codecs/sn622x-sdca.h

-- 
2.43.0

