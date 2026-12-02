Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE025606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ZBNHyXQv;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=RFm1k/ty
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5A812607CD;
	Wed,  2 Dec 2026 12:04:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5A812607CD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209502;
	bh=HOUaAL6Yjmnv5WHvV/KXuPwx6Yp6GgFw/h+9ocasB10=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=ZBNHyXQvP54ekchc2t3H6Ud7dQrKbnIUesvlFcSFqQKxExA4TwLCMpTKnC2j67I3u
	 VI+S691g8VRHQH3EXDhTUQnxfoEFe6esudrBdNO+tO1hMlO7Rjdmd28bOYn9aOWVRo
	 GcQeL8kSVZ12UXt3i1JhW5N6XD30HiQtk1fYu4BM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BCF0DF8080B; Wed,  2 Dec 2026 11:42:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D90DDF8080B;
	Wed,  2 Dec 2026 11:42:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 92218F80553; Wed,  2 Dec 2026 03:22:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.53.165
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796178141;
	b=S6oAo/JdMGke2CwJjtAh3lAlYxJJSc80hmegFrW4RR3k5bErsHNaW2VE8ZkxNhT2XzSH
	 s0IoKL7wE+xQwz3Te9tSR0Yb0yNtWqNDIb2MSz6S0f9k4/FjfgMNktACOXbmZf39dRFSI
	 u5jIPOxdw/zp+1ZvtnEKW7Y9di3Du1mcKN3oBehc8fB1P56ktdz4ZyC2N5rsD5pzye1WS
	 RtLOYC5gKZPZYZb644i8qTCwgHJGwzueam5EOvrwUux4RBdxItAqXMT/UiiUXJIu7WZ5/
	 HbYPZDV6JHsx15scc24FfviwY2ZnJQULGkYGFtELa6tjY1vrzXH078QPq6JddO0mgRQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796178141;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=HOUaAL6Yjmnv5WHvV/KXuPwx6Yp6GgFw/h+9ocasB10=;
	b=UZTOXjRmZZ9DRGcLnRYv9RHoayB94MSHz+JIwbPzcY2K6Uu6QIvKNFoW/qD19QjTU8IH
	 nPwlzUw8+UbCnUsB42gwEEdfF+4pvyv6ej7rbTQircIGdRc1eZvFtK+8BulPVxVKcNBTV
	 z92TGZ2xCeSSlS2wRVhD2GjV5CMwCMRa3iu309yg2gKOKho+bKlhz0QCIaCKg0Uo1H5D9
	 mbOvL7euNd5NzU4XQ75dQGD/0XBui42z3gAO8N+OpquD7S62tqqSvK9/vEkZ0mDN96/z7
	 LfFUY5jBZMouyOI3I7e9Zkr3rCEvgO46j+ZW+ufbN5GzUT/8nbttKzeWjcVyw9hnAaQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b="RFm1k/ty";
	arc=none smtp.remote-ip=160.236.53.165
Received: from mail-m16023653165.xmail.ntesmail.com
 (mail-m16023653165.xmail.ntesmail.com [160.236.53.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 33281F80496
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 03:22:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 33281F80496
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=RFm1k/ty
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c097daa;
	Wed, 2 Dec 2026 10:22:10 +0800 (GMT+08:00)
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
Subject: [PATCH v3 0/3] ASoC: add Senary SN622x SDCA SoundWire support
Date: Wed,  2 Dec 2026 10:22:06 +0800
Message-ID: <20261202022209.77448-1-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2348f36e409d8kunmf567d604db0458
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkJJVhgeS09JGElIGh1CSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RFm1k/tyT16OHhYRX6utcF5QWD++Xq1yVul9mDcSwNP3bgcX5S9hvK7atPA39AkRgUpitXCsI84K0t338P2IlyJI46Ha0qEvIcJfLFdGwXaRtvuT5eyINnQLY4s0FbBqzODAHdTDwVr2TUwc5vr1l1aL7N7APaYjR7UVbBZd6RM=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=8T7/D7sRvZ3FStwvAmvYzVcl0QK2Ld+CVGcdqIo+zQg=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: TJU5IRX7CEPN75ATAREWO6ZWXRZT337C
X-Message-ID-Hash: TJU5IRX7CEPN75ATAREWO6ZWXRZT337C
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TJU5IRX7CEPN75ATAREWO6ZWXRZT337C/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

v3 of the SN622x series (same 3-patch split: codec, sdw_utils, ACPI).

Patch 1: SN6220/SN6224 codec driver plus senary-sdca-sdw-common.c helpers
linked only from the SN622x module (SN624x driver unchanged in this series).
v3 rolls in Sashiko/review fixes here (attach/PM/IRQ, DMIC DisCo, MBQ
volume, senary-sdca-sdw-common extraction, etc.).

Patch 2/3: same diff as v2 (sdw_utils codec_info/DAPM hooks and PTL/NVL
ACPI machines). Review-driven edits for this round are in patch 1 only;
no new changes under sound/soc/sdw_utils or soc-acpi-intel-*-match.

Build-tested: x86_64, make M=sound/soc/codecs sn622x-sdca-sdw.o
senary-sdca-sdw-common.o (CONFIG_SND_SOC_SN622X_SDCA_SDW=m)

No hardware testing on SN6220/SN6224 yet; Tested-on will follow when EVK
is available.

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 Qianghua Wang (3):
  ASoC: codecs: add SN622x SDCA SoundWire codec support
  ASoC: sdw_utils: add SN622x codec_info and DAPM hooks
  ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire machines

 MAINTAINERS                                   |    1 +
 sound/soc/codecs/Kconfig                      |   13 +
 sound/soc/codecs/Makefile                     |    2 +
 sound/soc/codecs/senary-sdca-sdw-common.c     |  388 +++++
 sound/soc/codecs/senary-sdca-sdw-common.h     |   78 +
 sound/soc/codecs/sn622x-sdca-sdw.c            | 1541 +++++++++++++++++
 sound/soc/codecs/sn622x-sdca.h                |   96 +
 sound/soc/intel/boards/Kconfig                |    1 +
 sound/soc/intel/common/soc-acpi-intel-nvl-match.c   |   79 +
 sound/soc/intel/common/soc-acpi-intel-ptl-match.c   |  120 ++
 sound/soc/sdw_utils/soc_sdw_senary_amp.c      |    2 +
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c     |   28 +-
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c     |    9 +-
 sound/soc/sdw_utils/soc_sdw_utils.c           |  201 ++-
 14 files changed, 2528 insertions(+), 31 deletions(-)
