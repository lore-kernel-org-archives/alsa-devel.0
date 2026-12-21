Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599E0606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DZ0wOW/+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0B8EB601FA;
	Mon, 21 Dec 2026 13:12:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0B8EB601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797855162;
	bh=qTro/nxNB8FeXSW+EII6JTtyoEUZjxXW2cGCE/pXgRI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=DZ0wOW/+9/2VyaediMN/ZeWkqrPHsxf1iISbK94iunovyXZEHjJrlCCYAAcclE8fz
	 tlKX84IEqIdOcoga94Y9OqQOAhhUja2dbF8e8I0lwFZBIsAKD8kWVnM5vtzGL2qC+i
	 XFqjEThqRPqYWE9kZgn24WYQynkBNMJ7hu/XIZOc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0112BF80611; Mon, 21 Dec 2026 13:12:07 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C3CC7F80149;
	Mon, 21 Dec 2026 13:12:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 47A2AF8053D; Mon, 21 Dec 2026 13:12:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797855120;
	b=KKesl4pXb0Ve+u29jwmmLOzHvNIrPrvQlu/2NzMqq4eJ6koNbHNyTCKciI1wHIXTaPgE
	 4qjo7qsXolm5yLaNFnbh1aeajq5y4QrgCJ3cD1+wlMfkUZGahGehIJeCSaC2JVpyo9UIR
	 2dm+OF1zKZxi2m+E1O7CbJwDVyHHa4D94R8w3tMDR3dd+KY9KY+TaVIHemQU8ybsP7d3j
	 cS8BWnZEHT/0lnw+O2K2kq+KfFm6ldovYtUrxRZuRRBfm9pVs8u255mDTmJ1TpbDFj5wK
	 40AleNViaPccYcUG4ZYczJrocbAbphLfFyecWW25clOw8fhYMM5te9qXEj62oW5xZtA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797855120;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=qTro/nxNB8FeXSW+EII6JTtyoEUZjxXW2cGCE/pXgRI=;
	b=Nx9hcAHV9Gi6/Pj2T9zHJV4uILRi6V3jqww5Of2qMzg9i3xPXRQwky2piJdDJGt69P5d
	 0tvoE+YoB7N60yVfwiXBRCD5ZularClpF8nM6txWtc5KUwLkx5BvP5jSLz+x3FJMfOCtB
	 gYx6XUQYqmDP30FW1ez1u2p9eLU25YuxfnXwbTcp4N4Hw5z+nOJpPgJ4h7t0lUF+EUOcg
	 nxsH3VCSjmRsotzRkT37YlureHcQdVOUYmG4orFrKBYQTMeflpWdn5rsdgj2NThYo0ggb
	 rt2Epsn8o3b9d/YLP1LOCL6rAf+Zp3vTyUjUhu1VR29NsaXBQOOk3U1rodWPHXgB1YA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 6793EF80149
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 13:11:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6793EF80149
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f343b48a710c00-webhooks-bot@alsa-project.org>
In-Reply-To: <18f343b48a652c00-webhooks-bot@alsa-project.org>
References: <18f343b48a652c00-webhooks-bot@alsa-project.org>
Subject: dmix: persistent audio corruption after application pointer wrap on
 32-bit systems
Date: Mon, 21 Dec 2026 13:12:01 +0100 (CET)
Message-ID-Hash: K4RCAEFE3DH3R4USVBSD74PHFETF37PS
X-Message-ID-Hash: K4RCAEFE3DH3R4USVBSD74PHFETF37PS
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/K4RCAEFE3DH3R4USVBSD74PHFETF37PS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib issue #553 was opened from rparol:

### Description

Persistent audio corruption occurs after approximately 6 hours and 46 minutes of continuous PCM operation on a 32-bit ARM system using the ALSA dmix plugin.

The corruption begins abruptly at the PCM pointer wrap and manifests as crackling, repeated samples and audible echo.

Closing and reopening only the affected PCM client immediately restores clean playback, even when another dmix client keeps the underlying hardware PCM running.

### Environment

- Raspberry Pi Zero 2 W
- Architecture: armv7l, 32-bit armhf
- Raspberry Pi OS Trixie
- Kernel: 6.18.50+rpt-rpi-v7
- alsa-lib: 1.2.14-1+rpt1+deb13u1
- Audio hardware: HiFiBerry MiniAmp
- Sample rate: 44100 Hz
- Hardware format: S32_LE, stereo
- Period size: 1024 frames
- Buffer size: 16384 frames
- PCM boundary: 1073741824 frames

### Root cause

The helper function `pcm_frame_diff2()` in `src/pcm/pcm_local.h` does not correctly handle a large negative pointer difference when the application pointer wraps.

Additionally, `snd_pcm_dmix_sync_area()` assigns its signed result to an unsigned frame count.

The following pointer values were recorded during an actual wrap on the affected system with the patched library. The original function's results were calculated using those same values.

| Parameter | Value |
|---|---:|
| boundary | 1073741824 |
| appl_ptr | 0 |
| last_appl_ptr | 1073741264 |
| Expected pending frames | 560 |
| Original signed result | -1073741264 |
| Result converted to unsigned long on armhf | 3221226032 |

This allows dmix to request substantially more frames than the application has actually supplied, which can cause processing of stale samples from the circular buffer.

### Proposed fix

Correct the signed modular difference in `pcm_frame_diff2()` in both directions and prevent negative pending frame counts from being converted to unsigned transfer sizes in dmix.

### Validation

The patched library was tested on a Raspberry Pi with continuous playback across multiple PCM pointer wraps.

The observed pending frame counts after applying the patch were 560 and 562, respectively.

No audible corruption occurred after either wrap.

Further long-duration testing with the equalizer restored was also successful.

The arithmetic correction was additionally validated using 8,388,608 forward and reverse pointer difference checks around the boundary, with 32-bit integer types.

The patch has been deployed on two Raspberry Pi systems.

### Additional information

The original issue was observed with Spotify Soloist using a PulseAudio-to-ALSA compatibility shim. Diagnostic captures confirmed that the decoded audio samples supplied to ALSA were intact.

The issue was reproducible with the equalizer bypassed, and after eliminating sample-rate conversion. A standalone long-duration reproduction using another ALSA client has not yet been performed.

The current upstream implementation contains the same pointer arithmetic.

A proposed patch and an anonymized ALSA information report are attached.

[alsa-info.txt](https://github.com/user-attachments/files/36649364/alsa-info.txt)
[alsa-dmix-wrap-production.patch](https://github.com/user-attachments/files/36649365/alsa-dmix-wrap-production.patch)

Issue URL     : https://github.com/alsa-project/alsa-lib/issues/553
Repository URL: https://github.com/alsa-project/alsa-lib
