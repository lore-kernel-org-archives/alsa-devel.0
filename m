Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28071606A31A
	for <alsa-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=HF6lmpR6
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 65B11601F4;
	Wed, 23 Dec 2026 21:06:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 65B11601F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798056372;
	bh=WDEw5QT1bg8X6DKW/0zCkiN1V9ZFPmPRsqJ4UG+NehA=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=HF6lmpR6DgceiDxwphQUlMvZX9lySCWEGpj+l2W/YnLlnW87yount5DBNDYN/fQm7
	 MD0h5V2jl5Jl0A+GWxbrtGcgz0tgNVrV/F8aN6TAnj+ZG5M35HspbtrXScNg9HN6wi
	 OldG+16tpCBCrKyr5FjmLy5rnlU0SbNo/oPdY9PA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A8D42F80600; Wed, 23 Dec 2026 21:05:38 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 43354F805EF;
	Wed, 23 Dec 2026 21:05:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DE2CEF801F5; Wed, 23 Dec 2026 21:05:32 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798056332;
	b=QFbPdRcXTn+swZMHWI6w3p3hLZ2dZnDNoyDRQPDoXinhG9Ct4SAefPV9LRnyeFmQNpE8
	 AStWum4HGyHa0gi5JkyLlK5jc3xkuDaIsI9TYcQD5YjdpaBDQmr8y8dmYY5sN0V0KAxgo
	 2UPfXNIvGeg5rP0SxJfK74GD8RfVfwDc6UoNyzJVkKsKcu6a6eFQElPE3A+DQDjSfGmjd
	 l62pJYsfi0znlAQn+rdrAduSfgdZd3Yh410FFGmIVR0P6FqYSSzLoZCdw+PLtuohO1c8c
	 f1WsH+/orzNlIzKtzJA9Cd0vjymrI0arFjQSs82/B8/MuXpdlngEkh/eNQgI3m2G1LA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798056332;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=WDEw5QT1bg8X6DKW/0zCkiN1V9ZFPmPRsqJ4UG+NehA=;
	b=NV0zcl2QhTwWlGaBv4LvGZFmrO4oyyl49DsjlROhjtATaYU/llEsfS7+WSJTVANKZ3DC
	 YXo42JEcU7Ousq1fOVgNp7MvW+HZPu29k+MYZb7edA3NR78Oz2XvIGuhH12d6iWEqK47k
	 /+ILFez/ST7LcqorH5oq6VBV6ZN7lszVvZZ+SbyA8w/JJ0Ae5/jlhlfQ6ouv/m2VP01Zx
	 FapB6k8XYlW6FIVDXGXhnJzyTD4rE2TfeEn84n5ZNuhOUpYE3+pBbZ8yVyFzk9G3OBg0/
	 7uB2E5rAAuF9R0XKxXj+z6tpikV860q9VZTNQOU7XGnP4j195/m1mFrxoFqCG7qcUig==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 3F084F8012B
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 21:05:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3F084F8012B
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f3fab4c8e5fc00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/555@alsa-project.org>
References: <alsa-project/alsa-lib/pr/555@alsa-project.org>
Subject: pcm_meter: give the s16 scope a level for float, 3-byte packed,
 20 bit and IEC958 streams
Date: Wed, 23 Dec 2026 21:05:32 +0100 (CET)
Message-ID-Hash: B4RBJENO7YEMCV7FRDQXGBPZBE3XZU25
X-Message-ID-Hash: B4RBJENO7YEMCV7FRDQXGBPZBE3XZU25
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/B4RBJENO7YEMCV7FRDQXGBPZBE3XZU25/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #555 was opened from Gjuju:

The s16 scope still reads silence on every format snd_pcm_linear_convert() cannot handle.

Since MPD 0.25 decodes AAC to float, a meter behind a plug that accepts float (plughw) now gets FLOAT_LE and its scopes stay at zero; the 3-byte packed formats (S24_3LE, common on USB DACs) have the same problem.

Three commits, one per family:
- float / float64 (LE/BE): converted directly, +-1.0 full scale, clipped, NaN read as silence
- 3-byte packed and 20 bit: routed through S32 with snd_pcm_linear_getput(), as the linear plugin does
- IEC958 subframes: decoded the way pcm_iec958.c does

Only the compressed formats (MPEG, GSM, G.723) and SPECIAL still read silence.

Tested with a meter over a null slave, 1 kHz sine at half scale: every format above reads 16383/16384, the same as S16_LE/S32_LE.
Also validated end to end with MPD 0.25.2 on x86-64: Peppy meter needles move on an AAC station.

Request URL   : https://github.com/alsa-project/alsa-lib/pull/555
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/555.patch
Repository URL: https://github.com/alsa-project/alsa-lib
