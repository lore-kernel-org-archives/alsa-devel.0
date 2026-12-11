Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281BD606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DqFIZxHb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2BBA6601FE;
	Fri, 11 Dec 2026 16:06:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2BBA6601FE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797001586;
	bh=WDxSN6NgG5D6QcwHesdLGau8PjLGvM596JYJh1rH41o=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=DqFIZxHburLILDgsJbvayawZFggdX3dwnC/qd4/bgL6a9VdxZobpcHWL4F/xejlh5
	 tM+/X8W/ob9+yHI3Qn4OcsaIKqH3R68I+YNrwty/BRq2MwC3cACK2l/KiLxaFE3/sA
	 y69/qckbEZczdv8mIyXDP8gs80400DsspjR/fDi8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A5211F806C5; Fri, 11 Dec 2026 16:05:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5E945F806C3;
	Fri, 11 Dec 2026 16:05:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 922B7F80537; Fri, 11 Dec 2026 16:05:45 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797001544;
	b=DQ20jlKvxv2tTmpet6II/HaPH7Rc3EVfx1xwhR5mlgo24tVX4VWEL9vDnfOR93Kq3mwF
	 fSex7qCCu6iEGKOjoN00yh5TD0jo6u/nzXQk3ezpq6/2fVtBzvAOrCEfxoUsadgyMDzJx
	 fYfnafntKq0ahoSUk8JQZwZ8UtGhbQ+Mqkf1eR479g2aMq2nDPx8DQwIUkaK+jVuAXDmd
	 8BrUFdpfDP/gbRzkrYquYde5aAd2A9mjijHKwDA5uJO33z0myCt2Js0r6jBFEtjt6vPQI
	 FBe+brhz4qlsURGFMgnqWBIR2himFyzYCvaTGZc0TMePi65nGuWxg8IyII2gti4lFVg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797001544;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=WDxSN6NgG5D6QcwHesdLGau8PjLGvM596JYJh1rH41o=;
	b=EEqnwiGnVaVanZi8KL2BuAmesd+Kk4FzYWSu/0ZtRHRjFT8n0n+U1HcLb0ftAEEu6El0
	 uuNupPX55Gn9Pa1Gy2Q9V7tWgGlZ2GhrFk7VNiIznpojJaCJ7eXKrDG4mhIF+k5V7zKrg
	 x7dJZEJoSdZ79tL4nfb2ChbEgkNkNJhWrUPnXWEjXIU74r8jOBjnpUUrVsARVMyoXz9Vq
	 a5oA2aiZdQrHqYanumPHFL/5r99/KFrGd2wkHtpWIj883ilRZb6WH5gMzP9pAComwY3N+
	 6/rgt7xsSYzbaJ67odX1epHIgbnEpINs2+xIr8deJqpKgBrRh6dNlH3MayFEyibD3dw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id D0F5AF8001D
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 16:05:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D0F5AF8001D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f03b61e1c99a00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/950@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/950@alsa-project.org>
Subject: ucm2: HDA: mic - use Capture controls for auto-switching mics
Date: Fri, 11 Dec 2026 16:05:45 +0100 (CET)
Message-ID-Hash: ZCWDR56BIOPUNZWEDHIVLOSPRNSTK73H
X-Message-ID-Hash: ZCWDR56BIOPUNZWEDHIVLOSPRNSTK73H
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZCWDR56BIOPUNZWEDHIVLOSPRNSTK73H/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #950 was opened from FairyBand:

### Problem

Commit c17dfb63aeff ("ALSA: hda: mic: add initial support for driver source auto-switching") reused `HDAMicSwitch` in the `autoswitch` branch of `ucm2/HDA/HiFi-mic.conf`.

However, `HDAMicSwitch` sets `CaptureMixerElem`, `CaptureVolume`, and `CaptureSwitch` to `${var:__Name}` / `${var:__Name} Volume` / `${var:__Name} Switch` (e.g., `"Internal Mic"` / `"Internal Mic Volume"` / `"Internal Mic Switch"`), which do not exist on HDA codecs where the kernel exposes a shared `"Capture Volume"` / `"Capture Switch"` control on the ADC alongside per-pin boost controls (`"Internal Mic Boost Volume"`, `"Mic Boost Volume"`).

On affected hardware, the internal microphone device appears in PipeWire/WirePlumber, and raising the mic volume only changes `Internal Mic Boost Volume`, while `Capture Switch` remains hardware-muted (`off,off`), resulting in zero audio input.

### Fix

Add an `HDAMicAutoSwitch` macro that binds the shared `"Capture"` / `"Capture Volume"` / `"Capture Switch"` controls with `CaptureMasterElem "${var:__Name} Boost"` (matching `HDAMicEnum`), and use it in the `autoswitch` branch.

### Testing

Verified on Fedora 45 (`sof-hda-dsp`, Realtek ALC245, subsystem `0x1f751602`) with the equivalent patch applied to `ucm2/HDA/HiFi-mic.conf`:
- `Capture Switch` is unmuted (`on,on`) after restarting PipeWire/WirePlumber
- Live capture via `pw-cat --record` produces non-zero audio input samples from `Internal Stereo Microphone`
- The 'alsa-info.txt' is captured after applying the fix
[alsa-info.txt](https://github.com/user-attachments/files/36227286/alsa-info.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/950
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/950.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
