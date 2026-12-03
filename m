Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAEB606A332
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Tu/Yq3l3;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=chP/OB1d
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 079D76032E;
	Thu,  3 Dec 2026 09:30:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 079D76032E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796286661;
	bh=tPlnCL3uesF/h+QnEG+lE2d7CY/Lf8mBTMZP5H+yE10=;
	h=From:To:Cc:References:In-Reply-To:Subject:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Tu/Yq3l30LDYxAD1aPydXYykcFxrNI0T4sJiKNtAdT2ZUouXt7cagd/4MhPDjo4Vu
	 h7pY1KQBO5ZJMr64pLkffATMXp2satnT7qjU99rzmwKCUJqOG1zs+Iouz2VQM/K4XY
	 Hjz+2AZ4uNCinThT0G65umhl8EiQmzU0FVXhVjXE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8BE66F80642; Thu,  3 Dec 2026 09:29:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BCE81F80652;
	Thu,  3 Dec 2026 09:29:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 50E00F80552; Thu,  3 Dec 2026 02:42:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.53.74
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796262118;
	b=Qy0updt7Up1TOfPFAB9zoaYhkDpX5bH52DG8jsBuQ2tjt/wJX3dEnEBNDtefo56JsZTZ
	 hvVWDWKh4tzHyEVxxv9h1EHG2PTsVE4mlY5EfAa8D/ix++MzaAAxfyVP+f23iUEqWRDg5
	 0aGoj7Ig0zDfTyOuwH2bHSCozaJ8p1X48x/jwputgW3z47RezpPBsYRRVf27Q+MSrkdkU
	 dSIIo3++y5qc7d7MiR28Ah/42BPe6yiHz7NOZlsM2zKibL2wvBA1+/tRJ2LVATf6siS/e
	 FcDqUgEbm8IMJb8DzjL5ecUYn56Zv0E86TwxbZbX06fjHMIapHfkMn/lZ9G0yWmqbDw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796262118;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=tPlnCL3uesF/h+QnEG+lE2d7CY/Lf8mBTMZP5H+yE10=;
	b=NGHadapJYDB8rTDHMUXfcrL0hOVUMhSd5eERgWNtRFcNA9MiS8UOaFkNvO/it7uUg9BG
	 Dq1sCiveLmF6HV1bf4Spi9WrMmdcTi9u356TbzTeOndlc5naa2jZd9x5y74IinCHXzSgu
	 wOLJbXSss+PlwSeMTsy/rFORzz/LtWNniB/girFDfhNM0MB6gkexvDayFbPeoD84JpPxp
	 Tae9/qY4rB5qXAj0xYWYsBlTugE3j7PydFxU85JqzmqiIR3osXzxXHPGGl/EpBRuOXo7D
	 Ae3ZbeS8sfGxVZrbxHVH3hQ+nNjYzUnpt/eS1Sd7yYqQBWhOhG5L0ZZc0H/UILapIRg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b="chP/OB1d";
	arc=none smtp.remote-ip=160.236.53.74
Received: from mail-m1602365374.xmail.ntesmail.com
 (mail-m1602365374.xmail.ntesmail.com [160.236.53.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C33C5F80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 02:41:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C33C5F80217
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=chP/OB1d
Received: from Wangqianghua (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56e54d110;
	Thu, 3 Dec 2026 09:41:44 +0800 (GMT+08:00)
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
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
 <20261202022209.77448-2-qianghua.wang@senarytech.com>
 <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
In-Reply-To: <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
Subject: reply: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec
 support
Date: Thu, 3 Dec 2026 09:41:46 +0800
Message-ID: <00f501dd82c7$75bc9960$6135cc20$@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2Cx3QcP857OOqUSse7BfAbs7OXiA==
Content-Language: zh-cn
X-HM-Tid: 0aa239908e4909d8kunm775c1cbd6fe1a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTh5PVk9DGBhNSxlCHkhLT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVCQk
	lOS1VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=chP/OB1dKr/o/7NE41z6jDFvMuWSPgyYdN2TXcW0Ap1xw6Ksy/QQMsESgBvz5oQjOeY5f07nayHLq8WvBJcjZDJ4XBAGC/C3OX4RCqUMoXo4XSoTerhNhd5xWHUcAlNkZIdrhPyRLGn1polxsYwDoQErbmx39PiilgdyChzApfc=;
 s=default; c=relaxed/relaxed; d=senarytech.com; v=1;
	bh=tPlnCL3uesF/h+QnEG+lE2d7CY/Lf8mBTMZP5H+yE10=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DDKEIC7WBR7VKZBBX5IM7SAWXRKIIYUT
X-Message-ID-Hash: DDKEIC7WBR7VKZBBX5IM7SAWXRKIIYUT
X-Mailman-Approved-At: Thu, 03 Dec 2026 08:29:42 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DDKEIC7WBR7VKZBBX5IM7SAWXRKIIYUT/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Pierre,
Fair point on ordering =E2=80=94 I=E2=80=99m not trying to land a =
one-sided extract that only SN622x uses without a plan for SN624x.
Why SN624x stays on the existing driver in this series
SN624x is already in-tree and validated on real platforms. This v3 =
series is driven by SN622x bring-up and review feedback (including =
reducing duplication with 624x). Pulling SN624x onto =
senary-sdca-sdw-common in the same series would mean a large mechanical =
refactor of a driver that is working today, with extra retest on =
jack/UAJ + speaker + DMIC paths we don=E2=80=99t want to destabilize =
while 622x is still new.

What I=E2=80=99m proposing instead
This series: add senary-sdca-sdw-common.c and wire it only into the =
SN622x module; leave sn624x-sdca-sdw.c unchanged.
Follow-up (separate patches): switch SN624x to the same helpers once =
SN622x is settled =E2=80=94 same split you=E2=80=99d expect: common =
helpers first (or with 622x as reference), then a SN624x-only refactor =
with its own Tested-by / CI and no functional change intended.
If you=E2=80=99d rather block 622x until 624x is converted first, I can =
do that, but my read is that maintainers wanted to see decoupled =
products (622 =E2=89=A0 624) without forcing a big 624x churn in the =
initial upstream series. Happy to follow whatever ordering you and Mark =
prefer.

Thanks,
Qianghua =20
-----Original-----
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>=20
Sent: 23:46 12/2 2026=20
To: Qianghua Wang <qianghua.wang@senarytech.com>; Mark Brown =
<broonie@kernel.org>
Cc: linux-sound@vger.kernel.org; alsa-devel@alsa-project.org; Liam =
Girdwood <lgirdwood@gmail.com>; Jaroslav Kysela <perex@perex.cz>; =
Takashi Iwai <tiwai@suse.com>; Cezary Rojewski =
<cezary.rojewski@intel.com>; Peter Ujfalusi =
<peter.ujfalusi@linux.intel.com>; Kai Vehmanen =
<kai.vehmanen@linux.intel.com>; bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire =
codec support

On 12/2/26 3:22 AM, Qianghua Wang wrote:
> Add the snd-soc-sn622x-sdca SoundWire codec driver for Senary SN6220=20
> and
> SN6224 SDCA devices (speaker SmartAmp + internal DMIC; no headset jack =

> on the codec; HP/SPK analog mux is board-level).
>=20
> Share SDCA/SDW helpers in senary-sdca-sdw-common.c linked by the=20
> SN622x module only (SN624x unchanged in this series). PDE and FU paths =

> follow the

well, if you introduce this common module, why not show how it's used =
for SN624x first, then add the new driver for SN622x?

> in-tree SN624x SDCA pattern (sdca_asoc, DAPM widgets). Bring-up only=20
> registers stay as small OEM fallbacks when ACPI init tables are=20
> absent; there are no debug mixer controls. Address review feedback on=20
> attach/PM/IRQ, DMIC DisCo handling, and MBQ volume programming.



