Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51C5606A31F
	for <alsa-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=BMtOe53c;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=cFNfN/44
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D775E60334;
	Sun,  6 Dec 2026 16:05:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D775E60334
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796569564;
	bh=TTQ6FbjI6FybhZTzgHwNn94rcXiHz5a41NEuv4XKarg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=BMtOe53cCv9fyy9HgIaxmbYeQqO1prPo2edkWBXFxHdwDP+vCzROviE9kl1fCougP
	 YWg9UZ9km4InYWaE4I50EVN/FpxFhf6fdWQqQONF79jxUnCWmTlh7xAaBjTBLykH4s
	 GTtgS/IAVhI2NvdUah/LtNCqJ+gvYVbHimPhiEno=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BDD18F805EC; Sun,  6 Dec 2026 16:05:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EFD23F80600;
	Sun,  6 Dec 2026 16:05:30 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4F27AF80580; Fri,  4 Dec 2026 21:52:16 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796417532;
	b=f0ZfS/66gxfWPdtDTVr6eIqXw7gn5MqAOHd0XVWoiDiwe8H/A1rGkW/S9mu4yBU9oBNE
	 denk9fagdJ+nLFiuvgKPGCsAxA2ZuriKv5rcJ2oq/rtFiBQNsZVqC3qGYt3TRmNWPhyvk
	 2zB5URkm+Frhm35MhzvyIhOGFetE3w9mOMLEVEFAn5t5UaWlsrkvdEfOpCGlsIJ6T6+/x
	 JD0KrBYkD4NBSAYWWIzd8G5Sld2NH4bntdEDltQ6NAF3yxmdqehJya8ogR9ODSJ1odKGd
	 B/Qe8GOqwNTmY/QnLT3EDlnCpeyRU2RbdPirgbIvx+qUe8VbE9YWPoTLuIZL6X1POyw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796417532;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TTQ6FbjI6FybhZTzgHwNn94rcXiHz5a41NEuv4XKarg=;
	b=rVVnSTn0h8vpEaqfaLXEZyFqWY5cWplvMMRpxcRs47Ss0CNbxdg1i0porScES4lk9c4E
	 jygsfh3PLbQs2R9QBkgRmSQHM8sW327HWJ8LhTcEes5OzJ5xWJOVqxPuUfV4XJHKR9oeK
	 WgA7RncqAu0WoDCPMNZyCJK/0OXUjHRta/XW2YT/QYGvYM6a9E0i5KQqwYSC3z3MkHB6z
	 daO8VuzU5kdBj09zL/E9thQMdbANYyeWvVPgtTzu5N5KMErRy5MZkzxfPvuG5reWr+95M
	 Q06dYSDtyd3J0x6z706OI6CFhBYA2nOHRoYKEJcwZhUy2PRi6UOG+izevh4ctqRMUWw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256
 header.s=1984.8680eb header.b="cFNfN/44";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1BA15F80185
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 21:52:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1BA15F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256
 header.s=1984.8680eb header.b=cFNfN/44
Received: from submission (posteo.de [185.67.36.169])
	by mout02.posteo.de (Postfix) with ESMTPS id 395E5240103
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 21:52:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1796417530;
	bh=TTQ6FbjI6FybhZTzgHwNn94rcXiHz5a41NEuv4XKarg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=cFNfN/44cIRH9ve/za28lzMt+gjLPy+ARronzQM6hnxAbdJiQNYV+yUBKJOAijOru
	 n0gTMpLE/JymyIlTAce+PZUO9M7WrScIiAMetaVXQkh9bXpN8J5v5r1j4n3CVZn5nu
	 Ml620CK/P3OZ2pBtXwSe7g907zzFaDMev809y665sXUg2/aF3gq9AYU58pD+sLW2lu
	 HlMDgB42ytYTgiD26yZK2tvayHMXU3iQuQNA8Z36+HEZdBRzpPryJMX76rn+V1gXEO
	 1DcB/TwYPta8rxYiA5ZWVVf5RvxWCecmoRAnnYrtnK/TVc0PNukGkTjp/YA6Pzr92Q
	 1MXDZmUJLnuaQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jh3Zx59KKz9rxG;
	Fri,  4 Dec 2026 21:52:09 +0100 (CET)
From: "lmxty" <lmxty@posteo.net>
To: regressions@lists.linux.dev
Cc: alsa-devel@alsa-project.org
Subject: Regression: USB audio crackling on DAC SMSL DO400 (snd-usb-audio)
 introduced in 6.18.66
Date: Fri, 04 Dec 2026 20:52:10 +0000
Message-ID: <e9af2fe0-1266-4afd-9736-ee4ee3204c0e@aerion>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MailFrom: lmxty@posteo.net
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LPWKFAI2ZGH23DGLTNSZV6ILJNRGC434
X-Message-ID-Hash: LPWKFAI2ZGH23DGLTNSZV6ILJNRGC434
X-Mailman-Approved-At: Sun, 06 Dec 2026 15:05:24 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LPWKFAI2ZGH23DGLTNSZV6ILJNRGC434/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi,

I am reporting a regression in USB audio playback with my SMSL DO400 DAC.
Good kernel: 6.18.65 Bad kernel: 6.18.66 (and later, including current 7.x)

Hardware: DAC: SMSL DO400 (USB Audio Class, XMOS-based)
Appears in ALSA/PipeWire as: alsa_output.usb-SMSL_SMSL_USB_AUDIO-00.analog-=
stereo
Connected via USB

Symptoms:
Audible crackling during normal playback on the SMSL DO400.
The problem appeared starting with kernel 6.18.66.
No errors or warnings in dmesg, journalctl, or pw-top.
Recording the monitor of the playback sink produces a clean file:
pw-record -P stream.capture.sink=3Dtrue --target alsa_output.usb-SMSL_SMSL_=
USB_AUDIO-00.analog-stereo test.wav
Playing the recorded file back has no crackling. This indicates the digital=
 stream leaving PipeWire/ALSA is clean and the issue occurs in the real-tim=
e USB isochronous / feedback path.

Additional notes:
Suspected related change in 6.18.66: ALSA: usb-audio: Drop capture packets =
with bogus actual_length (and possibly other recent implicit-feedback / pac=
ket handling changes). Many XMOS DACs rely on a feedback endpoint even for =
playback.
I am happy to provide more details (lsusb -v, /proc/asound/card*/stream*, p=
ure ALSA test results, different sample rates, etc.) or test patches.
Thank you.
Best regards,
