Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29493606A689
	for <alsa-devel@archiver.kernel.org>; Sun, 13 Dec 2026 11:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DSVY2W2x
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4F14E601E2;
	Sun, 13 Dec 2026 12:52:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4F14E601E2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797162772;
	bh=gM1EQxU7nzF3NWwANmL9oLFeG7yIEA/+uAZZxJwk++I=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=DSVY2W2xvn7T10C9EiIlEV0BEWA80vp8VbZGjkUZun02T/Y+A8MZVNOBoYqU5oBPU
	 8KoJFxf6x66+3LRnl1RTGysDh1ikTsktXHNnJzSde0QEr0aP7PWVaUMdKgmmHMDehT
	 zKpjB36vkVa9YkbWCBn0oK+xM5VxH4GYGCpw5fcw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 041A6F806C6; Sun, 13 Dec 2026 12:52:18 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 64FE5F806C6;
	Sun, 13 Dec 2026 12:52:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B1C82F80549; Sun, 13 Dec 2026 12:52:12 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797162728;
	b=NrRKNhvtBobyaRg4AZi58D8HLIdaCwDLdyBJG8V8oqW67ebDTLqO2o6Dyme87JhYCd33
	 +hgGVOLt16zBGoFOa8QJen18Pb2BUHRFKhh2FiXgGfq2dBFQGk34kj0I+nvmoT2c7oLr3
	 g3WvbqCQ0qYJI3/lKqVzvH1Vv5zhkccJE/a4Nk3ppZRmuiiEa2PMdcWbfM7w61vCcaN9B
	 h01ZC3CR9lcBhBFpBmvRxKYWifRM+X0ihjjY2QUVfq+tsMweKJgRqCvSs2JqcCq5DTjjh
	 BqFYsxM78vtIR1+I6dWkNq1DY2KnsZk0rdjROqzSKXJtMa8TttNm0Mv7L8Q7bTi/LGw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797162728;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=gM1EQxU7nzF3NWwANmL9oLFeG7yIEA/+uAZZxJwk++I=;
	b=dPJVZHhwHHMwCrJWYXMgjtAkeX96lpPNgEzelTCnbcuXrx2jXZXJrcV63hcJnIN3QdHe
	 8FwPEZlgLYaG8deiuKCb2R5BuYPv5HFiStcksgCqdYB0tAiM+b4R+nSXDiV7mU6Bi1la6
	 o5t5uegAP4BVXRMP4jNQbwC9ZGiedS92dN/nb2aNWS3Nh3AHS5pexfak4qSnZX48kL4kt
	 QDzfLLj4ufmy5O7g1erIvem/pN3yhTlU9L6Ch74Wm3VhN9p8pR2vdpJSyOe30KKQF0FL3
	 HSxqGPhKppAaFxjWrMf2N0FyweAu61EoTizftB7UV8jmgon/jWKQ0MfclBDl/MoKZyg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 31372F801F5
	for <alsa-devel@alsa-project.org>; Sun, 13 Dec 2026 12:52:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 31372F801F5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f0cdfa63b5e200-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/954@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/954@alsa-project.org>
Subject: USB-Audio: Steinberg UR22C: add Configuration 2 (6ch/8ch) support
Date: Sun, 13 Dec 2026 12:52:12 +0100 (CET)
Message-ID-Hash: VIQWYNYMUFFJNSLWBM3NPYHC5PJBC74Y
X-Message-ID-Hash: VIQWYNYMUFFJNSLWBM3NPYHC5PJBC74Y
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VIQWYNYMUFFJNSLWBM3NPYHC5PJBC74Y/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #954 was opened from ray-powered:

Adds UCM2 support for USB Configuration 2 on the Steinberg UR22C, exposing 6 playback and 8 capture channels while leaving Configuration 1 unchanged.

UR22C.conf checks `bConfigurationValue == 2` to load UR22C-HiFi-Conf2.conf and set Direct to 6 playback / 8 capture channels.

UR22C-HiFi-Conf2.conf uses S32_LE only and skips capture channels 0-1, which carry vendor sync/telemetry rather than PCM audio:
- Playback: DAW ch 4-5, Music ch 0-1, Voice ch 2-3
- Capture: Input 1 & 2 ch 6-7, Input 1 ch 6, Input 2 ch 7, Voice ch 4-5, Streaming ch 2-3

Tested on firmware 0320 with alsaucm, ucm-validator2, and PipeWire on both HiFi and Direct profiles. alsa-info.sh output attached below.
[alsa-info-ur22c-conf2.txt](https://github.com/user-attachments/files/36283029/alsa-info-ur22c-conf2.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/954
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/954.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
