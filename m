Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6AD606A68F
	for <alsa-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=PToLXjWD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=co4J4Beg
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A215C601FF;
	Tue, 22 Dec 2026 15:28:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A215C601FF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797949747;
	bh=q8A6mAZRrTTMDcmZXVBZ+9xe3j3e4yXDmHeD6F2z5ic=;
	h=Subject:From:To:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=PToLXjWDotLIgJophEbG+mKEOvH9eq/Q53ip14j+WJdvILDLAAo3MEML4B/nAZ6N9
	 mDYPrj+Zwb0WRnbPbF9hxthCdS4sbmiPArOBWDmutGd8mRD012MQ9gEbLYnoF2J0Ld
	 SRWEoqd8CiKwPnOwMRNQVSRnUmXHimhrGgr+9Wwg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C863CF8061C; Tue, 22 Dec 2026 15:28:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 73ED1F8061B;
	Tue, 22 Dec 2026 15:28:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C330CF804B4; Tue, 22 Dec 2026 15:28:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797949704;
	b=btxrvi85S7ImVnUTIxkHTV0pjfATatSxGKdYViwwRlRBRRxAK9lSW9BRtjlRmVw7jdjz
	 rMhEXr5qpb3S/+xMhLOY99xXvgC52h4hD+MlBwufo0uLl045277F6kYYIr+AMbvGhfuTl
	 /M/ttbRwlwq3JPXZpbioZ8epVhoHxp5Z+v1o9IYsoOqGbXiIp23/VAB3AwUN7X/cNurz3
	 IzIfez9GHU+9B+VUllyrNdrUCwjj3wV4flw2o4SJynTgSr+HbPABfW6ThoppYMZF/LjQA
	 jqd4KWyiihgqoluYG3gR+WqvmkggTbjUhm+gHsDwegS762zUwLdtW30EiYk5laAM5IQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797949704;
	h=DKIM-Signature:Message-ID:Subject:From:To:Date:MIME-Version;
	bh=q8A6mAZRrTTMDcmZXVBZ+9xe3j3e4yXDmHeD6F2z5ic=;
	b=ru8Y7FsYJj5wbWML3/TasGpZgtYoDHjE45LjPTBuBJlGDS7F8qUm3e5XcfAY7+B3aajB
	 t83F1HI2R9Lr6iaB5UyQ5pACckhOiDcGvjybMWqDEQ91mlihO3rwtfoOBYUaOxxpmTpCg
	 3wM914zQvS/1rcWj0kUrpqI0ryE859A+jWIencsPeGQHDPWSe7/ig7qbOAr0yDGMBFyUt
	 pDs8EkH6/t9e//lwzBcBm0tdQC+TvYtNVOWKl9A/XShFMMpOaXYhBay6Q6kdaGcBR5wdb
	 Jb8BfbTs1g7uvkx1dgvNZ35xTmoNpC0A4vAfEa4nkIoj989oxU6H+Y5xDvvVmAgegZw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=co4J4Beg;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5B10BF80149
	for <alsa-devel@alsa-project.org>; Tue, 22 Dec 2026 15:28:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5B10BF80149
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=co4J4Beg
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3bb88bc379dso352426a91.3
        for <alsa-devel@alsa-project.org>;
 Tue, 22 Dec 2026 06:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949701; x=1798554501;
 darn=alsa-project.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=llwO65/ZRQko3oW8oVu9fwZPzuX/bqZkq7z8cHTztNE=;
        b=co4J4BeghZcEkD1f9HW48GmmuAC0q8cz0ly46H+w0EwXcm11DUKimjjKSuykvfMAvX
         0Hy4pzCZ1Bk+H9fB3eE+edrQxP4poSRxNQJN8W/L9+ykV9jtg60UueCghkbfdbNSg/tI
         QeMgByVSeWm+nwgMSBTB3IV4HVXw1KV4HZ1yOmnRDHwigS1X72n7fjketg1EysxoEBaG
         cxI/iGK1UabHnW1n3Pp+UHoLffCEk5GUzOETs6aP2YXCsye0rv24mjpMWs7eCpleyv8A
         1Azn0UoH04sOMvKGNCQDyFKoEbJy7fQc5IicY66boQCmzSarbvifgjnlfWH22xkTkQPf
         L5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949701; x=1798554501;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=llwO65/ZRQko3oW8oVu9fwZPzuX/bqZkq7z8cHTztNE=;
        b=DjMgUhwU8tuVXyW0qV1F8mA0BCAPkQfP2rcQIAmj3drQjH01RQ/uBuP84i2/zFsWFB
         ae+N3L90nbm0RbcS46/ehV3aJuMs9ZxZseDBDWSWi1qcrYEM6t0srJ3Xf/IZM/adj+2P
         aLDLobkPnQBQ+9K4FgUVoxW8AB6tHXTwL9Vy9IKDLHedPXpBW6N4U3rqc+QlCsx+trMu
         Y5/6XRw1EsUR30/F0ub56w7nHDhMX11KShkNf+6DYINgLwkJKUFRHEEA9HfXRCu5P/JA
         m5DtEOUsEHYrXPCtR0HT2Ydo25cVJaCJ8gvO76ZVNftoyXixVsfyDw+ImrwSAzi9mM3V
         db1g==
X-Gm-Message-State: AB4q+uGRxB36jNgt+Xa8/hGBwB75zgw7fvwzopNw6tVS2zBLTeORGFXS
	krRa3yamKkbazvnYU/MNRMnvCLNLtOdygRVU+nFiboMs7YP3AkP+DiynVAkuOw==
X-Gm-Gg: AZFdTZcYYbIQS/aMAus0joyeyO62BwcrNQ024jKZf+s3BcVD7YE+Xo16lCzxV8irvT4
	S8cLBSy7PD6aTqsXaAX6sTbmBxDvvzrk5iYcw9fR8eWCwLV2x0qOEin4ds2ambZTRPd82eUbL8P
	AEGDTYEprvcRMyF24/yjbGqQej97Uw5YcGHs9uwFH2FW9fqIoT3zebKm4r1U+2oRbmzEYisj1Hm
	fHkLd3Ox+4wxN7iw48CWg6UjQXCBVHm0AGbb8H5pSTGt/nhL/htqR8R/ZQuYSZ86MUusA3DFyhy
	O8Dc6YsSO9G/L2FXY+M87ppNUl+SslU8xsoXE/Jcn1JDeVg3WJ4qnv2ZxghTVAH2uHIJYnqEmzh
	MDH9yDsZgOi0LlFpGrjyZFri4kHqUFkLB+P6SShoVz5ldAFArsPeKf5Uv3igyP/jr/vgst8dm8j
	3R3b/SSLS4t5SnGipvCsTyuamGNI49EPNPZRQkDvaUDrZpr018Mu1hmvAQyqQi04LwUR9urh6km
	hxgYeUd3Rjiv7ZXRA/3CvaW7TzOg5asKY5uj7Pmmapd11kP18qHIeRvm6D2TIFvChSU8GccM96P
	m+zAQfwlXiABOR1N2Gay2Ww+95eNjf2QHnKLNqLJh64LIONGvdthe5l5BFtjmQM=
X-Received: by 2002:a17:90b:540d:b0:3b9:8904:e355 with SMTP id
 98e67ed59e1d1-3bbbb422ad6mr1874272a91.26.1797949700742;
        Tue, 22 Dec 2026 06:28:20 -0800 (PST)
Received: from [192.168.2.30] ([175.181.186.240])
        by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb815599a7sm11113114a91.5.2026.12.22.06.28.19
        for <alsa-devel@alsa-project.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:28:20 -0800 (PST)
Message-ID: <e3b3e3ab765f0055ae4cd09163970ab7912e8574.camel@gmail.com>
Subject: [BUG] alsa-utils 1.2.16: speaker-test sine generator outputs
 inaccurate frequency (3551.91 Hz instead of 3520 Hz)
From: debugging <happy.debugging@gmail.com>
To: alsa-devel@alsa-project.org
Date: Tue, 22 Dec 2026 22:28:18 +0800
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: UH3UNUTW5MWLQRHB6SQRK4774V67FXMC
X-Message-ID-Hash: UH3UNUTW5MWLQRHB6SQRK4774V67FXMC
X-MailFrom: happy.debugging@gmail.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UH3UNUTW5MWLQRHB6SQRK4774V67FXMC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hello,

In alsa-utils 1.2.16, speaker-test -t sine outputs an inaccurate
frequency when captured directly to a raw file via ALSA's file PCM
plugin (bypassing DAC hardware and audio servers).

Environment:

 * Package: alsa-utils 1.2.16
 * alsa-info.sh output:=20

Steps to reproduce:

   1. Capture a 3520 Hz mono S16_LE sine wave at 48000 Hz to a raw
      file:speaker-test -D "file:'/tmp/st_3520.raw',raw" -c 1 -r 48000
      -F S16_LE -t sine -f 3520 -l 1
   2. Measure upward zero-crossing intervals across the captured
      samples:od -An -v -t d2 -w2 /tmp/st_3520.raw | awk '
      NR > 1 && prev <=3D 0 && $1 > 0 {
      if (last !=3D "") {
      d =3D NR - last
      hist[d]++
      sum +=3D d
      n++
      }
      last =3D NR
      }
      { prev =3D $1 }
      END {
      for (k in hist) printf "spacing %d samples: %d times\n", k,
      hist[k]
      if (n > 0) printf "mean freq: %.4f Hz\n", 48000.0 / (sum / n)
      }'

Expected result:

Mean frequency of 3520.0000 Hz (48000 / 3520 =3D 13.6364 samples/cycle).
A custom sine generator tested on the same system is accurate to within
0.01 Hz.

Actual result:

spacing 13 samples: 5180 times
spacing 14 samples: 5475 times
mean freq: 3551.9133 Hz

That is +31.9133 Hz sharp (mean spacing of 13.5138 samples/cycle across
10,655 cycles).

Using custom ALSA C tone generation code with S16_LE, the frequency is
off by 0.01 Hz (scope) 3519.99Hz

After research it seems a change to the formula was introduced around
speaker-test 1.2.12

Measured FS is 48000.34 Hz and the BCLK values also confirm that the
I2S clocks are correct.
=20
Why 11.025 kHz and 22.05 kHz go silent
=20
At higher frequencies (i.e 4KHz @ 11025 s/s) there is no sound at all
while for example at 2KHZ there is.

In both failing cases (3520 Hz at 11025 and 7040 Hz at 22050), a =3D
2.006. When a is above 2, the oscillator becomes unstable: the output
grows within a few samples, overflows, and becomes NaN, which plays as
silence.=C2=A0

Thanks
