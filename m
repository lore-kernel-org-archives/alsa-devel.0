Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39B6606A31F
	for <alsa-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GPOGo6Ni;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgIMmL3G
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9379760350;
	Sun,  6 Dec 2026 16:06:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9379760350
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796569577;
	bh=cpx5g/IBzB6pPoMb24MwxkphwCtAni1lQt4ojt2/0Gg=;
	h=From:Date:Subject:To:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=GPOGo6NiG/geke/CcT0qbKYr204G+nSlzirIaOhe8Gqt4cn/ZjpT/R9JEkOux231t
	 rwfUjolAnyPE5X7qXXWjLrx2cCPPUo/fPzXJSPBRow++HkX82Kd0lwQs3yUQ6MAkkG
	 crTciBqjeuJ+hqevMlorkuyHmvov557SqpFjb9YI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 937B0F8060E; Sun,  6 Dec 2026 16:05:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 66ADDF8060E;
	Sun,  6 Dec 2026 16:05:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 59EC2F80568; Sat,  5 Dec 2026 21:34:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796502840;
	b=gPQ+/1iZrSNma35PP2DxxGhKwP3fzplFUhRiwMEbmAEA+80zHWjHTgWAvJthDYZb+S1n
	 jJN53PHJ2gCKiJk+f5+vlGMPB2wqt8D3ChGwx5uuXCzMmGYBaWvDGKSBkWbDgIufHzYJW
	 d+IVTA/XKHvfwO8itru4K7HF0f/gb+7jAB8BvQl6uzIhzgxn9F2pfx6YfmzRbEroxMaie
	 EdK3GBrcNXqLzYmCeSkze5RC223AiLTIcIePizmRPwC/LGrpCw1pnZHQUjP/miHyZqg93
	 LATS8Va6qHih4nBaTe1b3yBJG0/ExUDbJg8k6K9RiM0+3OHYfApElP4g03aa1vP8A6Q==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796502840;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=cpx5g/IBzB6pPoMb24MwxkphwCtAni1lQt4ojt2/0Gg=;
	b=js5ccSMZukl1Lb6buMcS7TkrFeD45kRoUFA/AGwhFqxYyMLu7ViZnxQhTruCBI0PEwgP
	 60m9GMaJ6BhFXIUuLwEPGPsI7/N0F8hycnjnuMBtZDdhRYgS/dtP7yYyhfuH/95DIcWzm
	 Wr9WxsUSor6rwvT2knzJmV3xiXO76hH5d8oy8DnlVKxVTdW51reoTqOiZjd6HLZ8eu52/
	 90bYba/FIY8lYIoEV2BuZ7Lu+E8uI1eGR5uJBsxvD/AkCwIsU2NnLG055eeyikRXtQIZw
	 /dMLDQjfqw8HvCVo5OhEcvmNNLmruQDQgBYY/WQcBQNd/rQISii7QggNhWEyOktyw+Q==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QgIMmL3G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 36B03F800B5
	for <alsa-devel@alsa-project.org>; Sat,  5 Dec 2026 21:33:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 36B03F800B5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QgIMmL3G
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6b8c60e0d39so2550695a12.2
        for <alsa-devel@alsa-project.org>;
 Sat, 05 Dec 2026 12:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502838; cv=none;
        d=google.com; s=arc-20260327;
        b=eTWsUrTBE1eZX9teda7P5h515i/Zw3deSY4LRwszOHIZGFBfSqL4IQRtQXUPzQ5t7y
         LhYo+Gx9LgAHUr1C5o55jYsIspHCfLpS977CrsL+pX/zoahG+piYzkmLAcvLRK0yR3Qi
         62Cj9cITaNfmnDoQtJLDinxmMnyYw24siTWtPzTeVLXineAz/vL1mP5QJQiMSzgkBetE
         V5RxuqhquMPI6mwbeNYz0NOuHdBXslfVIwqE3c0rEYGP6g0Jy0POL5HYHFhfsH7vRNqD
         nyO9izIrYNDlOjrEQeLJwQUp53d28k3TyeACkgN23zK6LjG34MthLOZMKMcupQgbqRHR
         tYRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=P3sZrECUb4nru4pwTe/UVcf5j3HlToVeZQJycEdNu5A=;
        fh=sLHHi6iQqDuXDvpzwAa2YApxG5d10s8aTTD4+ni0PbE=;
        b=brVrsToWQsReUvwMLLtxzgiw6m3QOkiquIb8NClbo8e4JWE2GSKJYFGRG6bV08jwQX
         xtIxP6hkCUgC4agNjZ84U5y2DME3QMDlqjgt12GnmCh/ohh2SakbGKEnYeyScIwBCOWp
         3pYn+qyiBVt7y8ONaoHMGb1+4G7Kg9hf2fvAeb2Pf5s1VdcfYpvDIpZVK6wojLPL1I27
         yb3ATXyn1MknU4YRvpOzSasQ0o3nw152AUQPYjgfhJ76Q+6WlOXIIIjojbUAdSW7asqL
         32KnHHlv9WSb0zuivmzspNigAERLMBDB+MDUuXqCaHqtlNKsKaQTMdG43kyyvRV3UNhH
         RC8Q==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502838; x=1797107638;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3sZrECUb4nru4pwTe/UVcf5j3HlToVeZQJycEdNu5A=;
        b=QgIMmL3GMOJ90swDeCy1fAFOExApL1Q/JmNK76tb9roSMx+aw3Z8sfUex1uu/0RjpS
         gS26HB01E9yc21/NBieoLC63+xOuvXvx+UqdvD6TLhwjua2pkq5SyM7VzvWnAV+OPDRA
         omhSH4rptx5YSsam8ZnFzzIczzlT4JPSjjhFx/18Po2PmVSWK+mA06FlYrvdyDVL5onN
         +BB3PHt2ZvFAEiCOyPqNb1Ht4EUTaPe9yO3BWFIVRV5uOuF8mARIA0z/Oj0bPXTKea83
         8OBNZL11Ge0trQ4UTFWBV7/U4XpMMVw1LvRtDnQpLSHIYVpeKcRVr8nJ4pSU/IcKVFus
         +hyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502838; x=1797107638;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P3sZrECUb4nru4pwTe/UVcf5j3HlToVeZQJycEdNu5A=;
        b=JdvbmNxbe4j0o0uSdKl0urz766CbArDlP6tUFWb2Iu1nPEJZoGWx5KRWmgAsgqIrKD
         d226w1gN39sa0fTrTT9dhrVTVKnR1VEwm8Nas/FFA8NW41bmbOZqe4Kqhwtwd99PO5VG
         S/JA2OKPIGhEDJS7CqgPf5NIY+agUItGBX5uH6NScj3Xi0Ve3clHb70dVUL352cUH2RL
         aaz+NueT07u3f2nfIBUGxef+tSpPWvDVqvVnbP9IAgFnU2U9/NefIuagsGU9MWdym3Ay
         MSM3VDYyAjRzfsVeY1RJLX16cBFhRxzC9CkLh+2mDZXp28ROeXUazlEmPBqvTxIYcx/H
         JuEg==
X-Gm-Message-State: AB4q+uHyMJt3bsWpeeRFoLorHveUvOajlu/XNCxWxJE7VIQ9FSlb/yej
	zXofkpfe8wPo1JyAth/7cvlYbfqb8mjcyidzskFq44OCbFLzLulsyIBIWzU0wRCXuZAvrpgvGYm
	hOBNuYeVt8zIoDNlrokrJpxhgDT6RuxqWLlg2
X-Gm-Gg: AZFdTZfgFqnzq/fJw7JCWJSMwvSzgjcWa8R7YX67vAG061TLeCOgTbGXEMCNYCtAQYS
	U7779em2ZmtQWGwNYpX+O/4+udpmIPgGbYaelOXAIy0V4n8bYxwOnRp5MRbb78/JycpKW1Bu4Xv
	xiDkJJk6GSin1P/sjuROAgM/qTDb49Rx1Iv2gqnWP4EgxJJNjs6OoVxdV8Pt5+u3ICce4OyOk8i
	v0fnluNMA8D0p9vbVTNsz1lAmMrWMrwPGP/WjbCpo/RpJI8NfLZUiC2afksg3dFHXMYnLYhTP+p
	hP5ifnA9ZhZ9B3zeqdt0GIFllMZvlTaXdoQVF9Dp5lm2vwlJWdfdTI7CP1SmPIFhoX74A9b3lfM
	NaEK11pUrYg+kEXbD52xYV/7rZZFbctb8c6dGOrGaZt3uAYPFDlBgeAp+DVF3q06bnuybdA==
X-Received: by 2002:a05:6402:1ed0:b0:6b5:5ee4:c9d8 with SMTP id
 4fb4d7f45d1cf-6bcc16453f7mr3554194a12.32.1796502837720; Sat, 05 Dec 2026
 12:33:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jhon Albert Martinez Aguilar <martinezaguilarjhonalbert@gmail.com>
Date: Sat, 5 Dec 2026 16:33:46 -0400
X-Gm-Features: Aa3M54oNIb0zj73B36MHocVg8MU2m-4eJj7j3fJxniPAQUydNvkV4RCrvi3Rc14
Message-ID: 
 <CAFgNGjHbZPY2iJ4a-i5=V7Qk6A-M04W9Av9yCnMXp2DL6=4mWg@mail.gmail.com>
Subject: [BUG] AMD ACP internal DMIC not registered on HP 255 G10 (board 8B2F)
To: alsa-devel@alsa-project.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailFrom: martinezaguilarjhonalbert@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SZVF3SGM7NZCGB2ZGYZVVSHQPJTTDPEO
X-Message-ID-Hash: SZVF3SGM7NZCGB2ZGYZVVSHQPJTTDPEO
X-Mailman-Approved-At: Sun, 06 Dec 2026 15:05:24 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SZVF3SGM7NZCGB2ZGYZVVSHQPJTTDPEO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi,

The internal digital microphone does not work on an HP 255 G10
(Ryzen 5 7520U). No capture card is created for the DMIC.

Hardware:
- Vendor: Hewlett-Packard, board name: 8B2F
- PCI SSID: 103c:8b2f
- Audio Coprocessor: 03:00.5 (rev 6f), driver snd_pci_acp6x
- Codec for the headphone jack: Realtek ALC236
- Kernel: 7.3.7-2-cachyos-eac (Arch-based, CachyOS)

What I see:
- snd_pci_acp6x, snd_acp6x_pdm_dma and snd_soc_dmic are loaded.
- The platform devices acp_yc_mach.0, acp_yc_pdm_dma.0 and dmic-codec.0
  exist under /sys/bus/platform/devices.
- acp_yc_mach.0 has no "driver" symlink, so no driver binds to it.
- arecord -l only lists the HDA card (ALC236 Analog), no DMIC.
- No related errors in dmesg.
- The BIOS has "Microphone: Enabled".
- The microphone also did not work on other Linux distributions.

My guess is that this board is missing from yc_acp_quirk_table in
sound/soc/amd/yc/acp6x-mach.c. I can test a patch if needed.

Output of the commands:
03:00.5 Multimedia controller [0480]: Advanced Micro Devices, Inc.
[AMD] Audio Coprocessor [1022:15e2] (rev 6f)
        Subsystem: Hewlett-Packard Company Device [103c:8b2f]
        Kernel driver in use: snd_pci_acp6x
        Kernel modules: snd_pci_acp3x, snd_rn_pci_acp3x,
snd_pci_acp5x, snd_pci_acp6x, snd_acp_pci, snd_pci_ps, snd_pci_acp7x,
snd_sof_amd_renoir, snd_sof_amd_rembrandt, snd_sof_amd_vangogh,
snd_sof_amd_acp63, snd_sof_amd_acp70, snd_sof_amd_acp7x
Hewlett-Packard
HP 255 15.6 inch G10 Notebook PC
Hewlett-Packard
8B2F
drwxr-xr-x    - root  5 dic 16:19 =EE=97=BF power
lrwxrwxrwx    - root  5 dic 16:19 =EE=97=BF subsystem -> ../../../../../bus=
/platform
.rw-r--r-- 4,1k root  5 dic 16:19 =F3=B0=A1=AF driver_override
.r--r--r-- 4,1k root  5 dic 16:19 =F3=B0=A1=AF modalias
.rw-r--r-- 4,1k root  5 dic 16:19 =F3=B0=A1=AF uevent

Full dmesg attached.

Thanks,
JHON ALBERT
