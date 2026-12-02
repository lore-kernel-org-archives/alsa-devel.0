Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEAE606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RPjAe/R3;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=X7JAUJCw
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5C0A660668;
	Wed,  2 Dec 2026 12:04:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5C0A660668
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209484;
	bh=ZUamGw2hgiWsKSYTRupq2cVZFwlBR5ORlGYa1GgNKPs=;
	h=From:To:Cc:References:In-Reply-To:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RPjAe/R3d1iTTEwJTt7XfqdNM0rGFsrPQzRt1jHIFDRIIcp5tzbOLJyRAUeAxdBCS
	 GPGEs0VDsO+JUY2bXwhAKBcZEnREfnCrrQt899G4YlGvFvQ9Yiq4wDA5Zfv1DLEvGY
	 J22PJZ5+6+F/H/GbQfbRDU3tcAKZaztKaEpuRYtg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0014EF89F84; Wed,  2 Dec 2026 11:42:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2FA37F89F7B;
	Wed,  2 Dec 2026 11:42:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1D505F804B4; Wed,  2 Dec 2026 03:07:42 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.53.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796177254;
	b=O1F/7ZUZFqrPq4DgSqrossyNZ8Iw2el4DMOWneiKHgfEDMNa11aRW+ESllVASMyjW5Y4
	 JSD5eQCmBIs9598okQBOjrVyYzxSMegQ8yCl+dLnpHuvXbmx48SbCSfpqNzQ5bfUVLcyo
	 j3Zh4ACxeJE6ejrCS0A2TZSRML05st+pfzGjL0VPulCG2S+uTq0TctyuHwrm6R3lEGNZ7
	 KVFeFFVk4Qmq1OQLWdlx6SGdTrQdFZ5inTh0aY1VwOomY9K9CbqDrfAQAueYAJVH3M79n
	 v7NpKdWBQQ5rkaySZ+6HgzTRgJPOpMambzBi9XFJCHJ2zhfjeMqyEkk41g+TZSAYZ4A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796177254;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=ZUamGw2hgiWsKSYTRupq2cVZFwlBR5ORlGYa1GgNKPs=;
	b=nqfU5okOxYeQOl+A0qDnKnn4KOy4zG5ycUNcgiFP9mDrBUWs/ulax2UtCT2GHGCWvfc9
	 ORraluZB4U2AUXEzhA4tbct18xwYGYolaA+AZaNHClj84D/4KN9tus3C/Iytaf3wRXTVS
	 9RMt3XfHkGfatrKUs6wp9GVVSqPh6Y+RWmsOS4P9QF2X1h5rsqF+sSiOGIWI+yWzk3445
	 0AUdvlyKurtHdC+KsGZlpraRtqAIOclMAQ1HEHhQNqAVEOJxiTGJUyByJGI6w383zcQWG
	 j1SOKlQBi3BNfBlmgXyVfCf5K/Axhp7ph0G3X1LvjiDbHdQ/njtQIHEJsb2d57gBlkA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=X7JAUJCw;
	arc=none smtp.remote-ip=160.236.53.4
Received: from mail-m160236534.xmail.ntesmail.com
 (mail-m160236534.xmail.ntesmail.com [160.236.53.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EDA15F8012A
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 03:07:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EDA15F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=X7JAUJCw
Received: from Wangqianghua (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56bfef281;
	Wed, 2 Dec 2026 10:07:23 +0800 (GMT+08:00)
From: <qianghua.wang@senarytech.com>
To: "'Pierre-Louis Bossart'" <pierre-louis.bossart@linux.dev>,
	"'Mark Brown'" <broonie@kernel.org>
Cc: <linux-sound@vger.kernel.org>,
	<alsa-devel@alsa-project.org>,
	"'Liam Girdwood'" <lgirdwood@gmail.com>,
	"'Jaroslav Kysela'" <perex@perex.cz>,
	"'Takashi Iwai'" <tiwai@suse.com>,
	"'Cezary Rojewski'" <cezary.rojewski@intel.com>,
	"'Peter Ujfalusi'" <peter.ujfalusi@linux.intel.com>,
	"'Kai Vehmanen'" <kai.vehmanen@linux.intel.com>,
	"'bo liu'" <bo.liu@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
 <20261201025636.60506-2-qianghua.wang@senarytech.com>
 <59f99b1e-b1c5-4953-aab5-c6eb3e869f80@linux.dev>
In-Reply-To: <59f99b1e-b1c5-4953-aab5-c6eb3e869f80@linux.dev>
Subject: repl: [PATCH v2 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec
 support
Date: Wed, 2 Dec 2026 10:07:24 +0800
Message-ID: <00e901dd8201$e03b6530$a0b22f90$@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2CAd8RU2/qNxHIQYq9n+ts68uhSA==
Content-Language: zh-cn
X-HM-Tid: 0aa23481abab09d8kunmf09be774dad760
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk1PVhlJSE0dH0lPSUNMGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVCQk
	lOS1VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=X7JAUJCwJLdozH2c5NDbC1CAp8xpNjLykhwRUlMA/Eb0QS37Zjeo6zZfVBDbgtEu1eg4PZpLIDKHSqyj13eLkWwm9S7J4mwvXLMCOQFHquRseHNJRa3bphkd0k7d9qFs5Ffmihgu0r3MCx5FfmNd7XBBl5m2nITKqTzP8hhDyGc=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=BsKa/PhsVScPixURReq/eFB3dJ0j1HQvORSaGaAWkS8=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZHC4GUKYMU6JSMANPWEKOJMCAWUONGST
X-Message-ID-Hash: ZHC4GUKYMU6JSMANPWEKOJMCAWUONGST
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZHC4GUKYMU6JSMANPWEKOJMCAWUONGST/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Bossart:
	Thanks =E2=80=94 agreed the SN622x driver repeated too much of the =
SN624x SDCA scaffolding.
SN6220/SN6224 and SN624x are different codecs (622x: speaker + DMIC =
only, no jack; 624x: jack + speaker + DMIC). They stay as separate =
drivers; we are not merging them.
Next revision we will add a small senary-sdca-sdw-common helper layer =
and refactor SN622x onto it. SN624x will stay unchanged in that series =
so we do not need to re-test 624x; migrating 624x to the same helpers =
can be a follow-up if you want.

SN622x also picks up the review fixes (MBQ, re-attach io_init, =
bus_recover, PM, etc.).

Thanks,
Qianghua

-----Original-----
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>=20
Sent: 1:27 12/2 2026
To: Qianghua Wang <qianghua.wang@senarytech.com>; Mark Brown =
<broonie@kernel.org>
Cc: linux-sound@vger.kernel.org; alsa-devel@alsa-project.org; Liam =
Girdwood <lgirdwood@gmail.com>; Jaroslav Kysela <perex@perex.cz>; =
Takashi Iwai <tiwai@suse.com>; Cezary Rojewski =
<cezary.rojewski@intel.com>; Peter Ujfalusi =
<peter.ujfalusi@linux.intel.com>; Kai Vehmanen =
<kai.vehmanen@linux.intel.com>; bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH v2 1/3] ASoC: codecs: add SN622x SDCA SoundWire =
codec support



On 12/1/26 3:56 AM, Qianghua Wang wrote:
> Add the snd-soc-sn622x-sdca SoundWire codec driver for Senary SN6220=20
> and
> SN6224 SDCA devices (speaker SmartAmp + internal DMIC; no headset jack =

> on the codec; HP/SPK analog mux is board-level).
>=20
> PDE and FU paths follow the SN624x SDCA pattern (sdca_asoc, DAPM =
widgets).
> Bring-up only registers stay as small OEM fallbacks when ACPI init=20
> tables are absent; there are no debug mixer controls.
>=20
> Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

a lot of the code is copy-pasted from sn624x-sdca-sdw.c, with only an =
s/642/622/ change and the jack support removed.

Can you extract common parts and limit the duplication? It'd make the =
code easier to review...


