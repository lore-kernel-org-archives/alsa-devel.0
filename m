Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1676D606A31D
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vSu+Gd8p
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id AEA8C601B1;
	Mon,  7 Dec 2026 18:01:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz AEA8C601B1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796662880;
	bh=MdhZKqACUCXz8YNOlm/hlXh8Jm2opykUIm9V6dqQrVo=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=vSu+Gd8pWO7LUdcys3iCF0JYBc69aA0/sKhne7b+5rY4/T/bHRcs20+74KajK/ioI
	 ejsnFX8aq4g54Ku8GvnLAJ6YNDdEK5wc3a9cr9rbiZmaPrvpQlQYeqWbKschlJqcYc
	 pfX/i7ty3W9pl+hPwhIMQVOmvnEIzu2cALmV9pmg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DB704F805F3; Mon,  7 Dec 2026 18:00:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DBEB7F805FD;
	Mon,  7 Dec 2026 18:00:48 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 15FFFF805B6; Mon,  7 Dec 2026 18:00:35 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796662829;
	b=Fof2FuiHrOzEiqvLSdWWZTnFVC8DoCIifaZQ1BFpIuAF+Pe9rKWcRsqi25nB0ULwOL/N
	 mfPwtatJf4WkUK5kA56ckp3l9/dNQhjoG91q8a0rYXzFEUIfZEJP86g7r5SvGqfR4wGWj
	 mTmjP0fAVLYmn5Ecoh2cxbl+mA3wOZf+ZIVd8mAdDxh9W0QrfGZ0jUIy/ybbIyOEI1d1J
	 aeiHAIpGDWrHzG65BEzUCVu4tkaSABPcyh4/tX2CUsjk9Mm1GZfuJG21mXfYRKma1l79a
	 zVp2pI/iv54WvVT3WILR0wM0tQAEzoiHXe8Qzxc85HioCOVPJI4FiOj6tRORCFlesrg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796662829;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=MdhZKqACUCXz8YNOlm/hlXh8Jm2opykUIm9V6dqQrVo=;
	b=J54d4PHw3mTf0fqJx3oVtStLqoSKG4uGnFF3mQx0bKL2wrcGteBtg1P8yyoxVHuCvc6Z
	 5ejPCQQHTmpGV0pFTKf7KAu6bMLKsBtFqkCIy11UOvIvgf3YeX8osXaXH+k6me/RMXYZX
	 Jw1pdiI4VkJIKgaU0be9Eq1MJP6CStIIxl2XNA4Rak8rtMpDOpFm5LV2bm3IkU7rPI03x
	 s3Ql5PWrVWqQqdEHiNEEV5hwxyf7sD6gvp/DZFS3AheKRckM0PTfM40Pgh8F96dMVJV+B
	 4xd0IffUEjjAmu71U6/0saA7v1OmqFOAdSox0ABgen7yVgPKkoM4gCj5REGFD7YPIdQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 49CBAF8026D
	for <alsa-devel@alsa-project.org>; Mon,  7 Dec 2026 18:00:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 49CBAF8026D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ef075281f17300-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/946@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/946@alsa-project.org>
Subject: ucm2: Qualcomm: x1e80100: set the Yoga Slim 7x stream volume default
Date: Mon,  7 Dec 2026 18:00:34 +0100 (CET)
Message-ID-Hash: VUVBYVRGBKETRF5YK7FXMKB4V2JO4IJG
X-Message-ID-Hash: VUVBYVRGBKETRF5YK7FXMKB4V2JO4IJG
X-MailFrom: github@alsa-project.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VUVBYVRGBKETRF5YK7FXMKB4V2JO4IJG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #946 was opened from mich-de:

On the Lenovo Yoga Slim 7x (83ED, X1E80100) the built-in speakers are far too quiet with the current configuration, even at 100% system volume.

## Cause

The AudioReach topology initialises the stream PGA to `8192` of `65535` (-18 dB):

```
$ amixer -c 0 contents | grep -A3 vol_ctrl
numid=108,iface=MIXER,name='stream1.vol_ctrl1 MultiMedia2 Playback Volu'
  ; type=INTEGER,access=rw---R--,values=1,min=0,max=65535,step=0
  : values=8192
```

Nothing in the UCM tree touches it (`grep -rn vol_ctrl /usr/share/alsa/ucm2/` gives no output), and `Slim7x-HiFi.conf` maps the sound server volume to `PlaybackMixerElem "Speakers"`, which is the WSA884x PA gain (0..6) and not the DSP stream gain. So the stream stays at -18 dB no matter what the user does.

Decoding the shipped topology shows the same default in the PGA module data (`stream1.vol_ctrl1:tuple0`, `token102 8192`).

## Fix

Add a `BootSequence` default, the same pattern already used by the X13s and the x1e80100 CRD. The value survives playback and HiFi -> Off -> HiFi switches, so a default is enough and the user can still override it.

Measured on this machine (speakers, system volume 100%):

| `stream1.vol_ctrl1` | result |
| --- | --- |
| 8192 (default, -18 dB) | audible but very quiet |
| 32768 (-6 dB) | clean and loud enough |
| 65535 (0 dB) | the speakers distort |

I applied the `cset` from a copy of the UCM tree (`ALSA_CONFIG_UCM2=... alsaucm -c hw:0 set _verb HiFi`) and the control goes from 8192 to 32768.

## Notes

- The control name is 45 characters, so ALSA truncates it to `SNDRV_CTL_NAME_LEN` (44) and the UCM has to use the truncated spelling. Shortening the mixer name in `audioreach/module_vol_ctrl.m4` would avoid that, but it is a separate change.
- Other x1e80100 machines using the same stream subgraph probably have the same default, but the right value is machine specific (speaker limits differ), so this only touches the Slim 7x.

Tested on a Lenovo Yoga Slim 7 14Q8X9 (83ED), kernel 7.3.6, alsa-ucm-conf 1.2.16.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/946
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/946.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
