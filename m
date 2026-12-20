Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90E4606A31A
	for <alsa-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=r5w0OwRM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4553F601F1;
	Sun, 20 Dec 2026 11:07:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4553F601F1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797761278;
	bh=Cut6P+lXw4GKRLGdyZB9CpBgPkNuB+pUtLYmR+Ez56I=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=r5w0OwRMtaIapCGniqyoVdOqk80TP2ZTrWaH43Sby9H6Jt5AqdrBqYScZDqG+GqwU
	 C/8B9zWJD9ykBfEW/usHwbCkPt1zcE2YDVza0s/ufzM3/l/9yYVaawwTLXRn9UNBf3
	 SN2GH22jrnCzekHJbo6G+6Rr5JrAyU/QXO706GNg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E117BF8061C; Sun, 20 Dec 2026 11:07:24 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8E239F80620;
	Sun, 20 Dec 2026 11:07:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D6B35F80557; Sun, 20 Dec 2026 11:07:18 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797761238;
	b=e6lKR1YbKogWsmbtJs7v3br9RHnAD98o/jQnW6y3Sr6JKuNjyxcNLn69kfwOWCd5ESFy
	 DqT7l12relSOR+Aobv+7mHdRK+bJs2bTVXWWL40xE+e+zHrPDet4wF2j2bkLkyrXnwKbb
	 imnLpjSSVd5tVxFZw8bCTnGtBAeFR24HtnLKliAOuj4JALcMKvadjhbMF5a7vXQshgs1U
	 lezxmMEIrsf5xZV9fEuUfhQT7q2SCnvCYAJQiKtEn/D5p1oB68R44xyEdQTOGXfx5oLhU
	 Io7FfwAwuRiwGJfOWi+iL7Dhb2ZfsnYCq1O1UBZH5hnp9VeFQiZgZSJ6fXvWbEpz5Tg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797761238;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=Cut6P+lXw4GKRLGdyZB9CpBgPkNuB+pUtLYmR+Ez56I=;
	b=pv5yXD/Xrh+x/lJimA7q7HCE51uUnCQTEwn+A7JG/Wmo/4Jx94RkLbWIxFX6idHpsKHd
	 8PE6LZUXRaKO0XpcWNDaqDXeE/Hcz9JsQKKkcox17S1XnUIF8yqhrIgZzgYQl7YM8ydj7
	 jX1wWBSufdXNAPfZo6+xLk22chznfeqxSqDoDh4Z0TpCh4aOVwPN3Gj3NTZvX5YwI4BEf
	 3GIrLlU+QYRWEWWpILzRoKqUxpoftiEEIkM5Khkdy2cITUJDa+RJ9tvzP1Etc1qG5edFr
	 41TgyJpM4iU1IH71RD0meElIpYKJFadynth9gBJDlpoC0n04heEEIHiXQadcaEEs6Uw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 4222EF804D6
	for <alsa-devel@alsa-project.org>; Sun, 20 Dec 2026 11:07:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4222EF804D6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f2ee51e2ca5f00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/552@alsa-project.org>
References: <alsa-project/alsa-lib/pr/552@alsa-project.org>
Subject: conf: USB-Audio: use PCM device 1 for IEC958 on COOLEDIT HIFIdelity
Date: Sun, 20 Dec 2026 11:07:18 +0100 (CET)
Message-ID-Hash: 2HGUTRXGPHSEM7HTOCLKTYV5QTF2VU7F
X-Message-ID-Hash: 2HGUTRXGPHSEM7HTOCLKTYV5QTF2VU7F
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2HGUTRXGPHSEM7HTOCLKTYV5QTF2VU7F/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #552 was opened from shyeyian:

My `COOLEDIT AXF-16PRO+` (0d8c:0089, "COOLEDIT HIFIdelity") has the analog DAC on PCM device 0 and the S/PDIF out on device 1. 

`iec958:CARD=...` defaults to device 0, so PipeWire's "Digital Stereo (IEC958)" sink actually plays through the analog outputs, and the optical out is silent.

Adding the card to `iec958_device` fixes it. I've tested it with a speaker on the optical out.

```
$ lsusb -d 0d8c:0089
Bus 007 Device 002: ID 0d8c:0089 C-Media Electronics, Inc. COOLEDIT HIFIdelity

$ cat /proc/asound/card2/stream*
# ...
stream0: Interface 1, EP 0x05 OUT, up to 768k   <- analog DAC
stream1: Interface 2, EP 0x0c OUT, up to 192k   <- S/PDIF
stream2: Interface 2 altset 3, EP 0x0c OUT      <- same endpoint as stream1
```

Before: with the IEC958 profile, stream0 is the one that goes Running.
After: same profile, stream1 runs and the optical out is audible.

(It's a PCIe card, but the kernel sees it as a USB audio device.)

Request URL   : https://github.com/alsa-project/alsa-lib/pull/552
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/552.patch
Repository URL: https://github.com/alsa-project/alsa-lib
