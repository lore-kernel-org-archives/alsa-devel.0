Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4436E606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SPwJiw2b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa35811q
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 82CA1601F7;
	Wed,  9 Dec 2026 17:56:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 82CA1601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835377;
	bh=rC2yxrLfOeUqOyjVxM6hEUsWs53nYG7jHwIrIR9h2UQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=SPwJiw2bnyX+aOc1yyOcCa8/bZr3Va+QfVTiSCJMWQVl4PyAMoQ+3+PQNfyjzMnP3
	 5dYJdCWzM1EZRqxOEWYusfrXYkNt6OPMWHuqJILbvw03a+MGpeHXZfSc5sYas7kbSY
	 BF/iqzuLnoYnVlFILjcYsPsX+SSDWcicpZeTMjrE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 124D4F805F4; Wed,  9 Dec 2026 17:55:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E111EF805FE;
	Wed,  9 Dec 2026 17:55:41 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 261E9F805B6; Mon,  7 Dec 2026 22:27:38 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796678857;
	b=eoxNhy4N6fEi+dH4DTXOUIqzaHTdZ0sw2L/nYzNuajfGHPPbURtru0PMCZnVAFzIPejU
	 4NT7AsM+xwLc1dT2orqte6Q1Rpf/Lte2NClMdBh4XsYKGuYy5BgD3k2NsiQd7stYyhJ4z
	 bLahcbobvQDY4fSdjZydsapc8UYxsxIqspuTVXWV20MfV2lRk4ZnirvpVLPXLAPEgSHuy
	 O+4uLxfvSkdKo5LLE8+uRmJ1mUc0GDLJACqP4URi0vpBPLEATb6G0l/ns/MP4/U9g+shs
	 wiyUJXoEdqk9pW+ORtQ0ELbuP+k1EBzjCOiGDW5bZc1VMGXEVEHPVaI75mVyEXpa8Bw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796678857;
	h=DKIM-Signature:Message-ID:From:To:Subject:Date:MIME-Version;
	bh=rC2yxrLfOeUqOyjVxM6hEUsWs53nYG7jHwIrIR9h2UQ=;
	b=FkAXAPnZJi4nTfSA32VdRNN2ETW0+rJGRT9PkgVwN+HIc2FqkSoLqdbL4/WR3JCoLM6m
	 fTF/d3bI2o4fIC/3hefGgyEeRfO+OMCW0X751L4D3pyfGQE6YWFoCcAiVA3IvNv1dUdfw
	 z5z5+ykgShPeAtT22F1rPzrcLjOew1zHc5OK4lsaBOJ1c89EyLkDjujl6hDEEgVVQsu71
	 Hgg0O6yxh6/fSkSWu7EM7RzzuYadUKBuFL6F4MSSK6tf0MAaxzBl8jHf8CLmp/3XxvOiG
	 k1lWGXaxsUSjlNuDo28pbGIe44KxIEJUTXaIZwRnTy8O26n6qzh8VrCu5ooU8zimD3g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Pa35811q;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 532D0F8057A
	for <sound-open-firmware@alsa-project.org>;
 Mon,  7 Dec 2026 22:27:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 532D0F8057A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Pa35811q
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso2555758f8f.0
        for <sound-open-firmware@alsa-project.org>;
 Mon, 07 Dec 2026 13:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678855; x=1797283655;
 darn=alsa-project.org;
        h=mime-version:content-transfer-encoding:content-type:date:references
         :in-reply-to:subject:cc:to:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gDRS+KIXGQAKBesY7t32CT0zaoU78iKswiItQkZnkU=;
        b=Pa35811q8nyPMeCi3+AhxGBoFtSutyfw6lZnI3qLSgfL4ChonrKZSgBTafIFMSsnm9
         VKDsOwW08KKQJoBXJJXv013VxGyzS20XJm7uNzHfXeySG7sUzI/p58qZrluFWaUw/JSn
         nG23RkWlk5WSsqR8nMqdB1bnNDlKmgxDZL7fHfkdj7TS+fog4g8PTu+zMZnYjMrBtDmj
         GT+3542LEBb7332R7UVuueTrawd7wFlkHpqx0ja6f5D4gMG8JCzp4HI2I58E3qDwKIgt
         ACa9BeonQin6KZ3B2P3jnroAPRZUCfw0MhUqM2q8FSHlaenn0qx2Fir44gaRZXGrbegr
         6m+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678855; x=1797283655;
        h=mime-version:content-transfer-encoding:content-type:date:references
         :in-reply-to:subject:cc:to:from:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gDRS+KIXGQAKBesY7t32CT0zaoU78iKswiItQkZnkU=;
        b=MRpUUtrLoGYdOD5Y5fh1jFbSiOXOAN+eU1FcMOU1wFjda11YxD3O8TUuDS+VsOwUBa
         IE7KtyDDNtufLhFXP8SxbgiRLoywRuaf3P+az6lfdTTFwhsjKvLOT1kUqx7GUq56arIo
         FyvrKM2kms618gkj1GQ8LOjsQCnAzCIJGUh6HrP5ZDrenXiH89IGrOKoYo0uoPaj6Qej
         G4zrjcJony5ANGPdxkZnY/e3EyaBPgsyY/zgzjRhCJv0zXg6RRT8YyEwWNuOwKXLQWGa
         sdDDXHbycQQ9C1RQr0N3Q+/dp6HMK7GlCyy9lWvj6f3kFe6ANd4lcYvR9rm2OM6QdK1M
         hPUw==
X-Forwarded-Encrypted: i=1;
 AL+hErFeHtBJd9dP21LJ9m0cUIoQbnGtzQtP8hJOpNSmREqFHg9rMWa/r3rPEYaa/VV7IhyL4y1xlOR5kcxdVfY/V8BSdAg3@alsa-project.org
X-Gm-Message-State: APuU4Z+l4Soiz5+DNB/3oGKvjRUIrptYwypmr1+Y30SELgD99nA0f3rp
	kAmqsHYzNLCKhZwmtoUnyqdC97J0g1/J/WcpvsGvpHUXksz1B2++YMf3
X-Gm-Gg: AZFdTZdvujp9jrDmie7CGfRuiFiWBwo48pfZWlfr55fypn2e/6dvZj0kQAD/TGX0xky
	QfRLbQilrAlY6SdjhcFLFdySFUnN439flGoG5AZaZ9xzDeDq9Ve3J7ke0+UwUbfJKQxb4SHpxkJ
	DVzPYYqVctFDHUK/fUuTcFpJLHN0kv+Hur65WyYcUoCR+feOcfH9veN6dd25oiFM+Q3vjyRpBJT
	qH5g/Bv+0toT1b/CTNN2S8IkcNtUSFs8DQAwNiibDeT6Ywrx/nY8fvWxJ92VnwMSIu1JQ2Ub9WL
	SVBn/rapmiKi4HpLdETbky90x2xeZD5D7ashErkrI5bzBW1Vyps6rUQCgRZm1C7vNfRXbgNz/lA
	pClQPxG60BtfML7lqiUBA/ZP/K+znxTbWHV/X/cBTFmR1qZOcTfYnEAuMbVxVt07S9HjeiR5zYH
	Jv2ZPRc/JdyghWvfW5s8Lohaz91T5SWQqIdoiVd+whIZ1mp/oHwVbDkkR0I+TqwFpNUxNihf9JJ
	b2ncmPU0oJjLl/xeFAyIXBSLAEuqbI2Mj8zltOAm1erSQ9xDm5Ru/cNpclCJRR+Hi4+Ab/zX5Kz
	w3dyhhvel1pD/bnas8h/QLo2dqk+pgrK9EP2eQvTMhtYwN2wZa9ywUYQVUI0sRjlECQN/k6ybId
	waFW34fwj9y/qgo8mQaRLY9go/l0sbbQ=
X-Received: by 2002:a05:600c:1da2:b0:4a5:87b3:ddc1 with SMTP id
 5b1f17b1804b1-4bbeb8d7524mr236102305e9.13.1796678854986;
        Mon, 07 Dec 2026 13:27:34 -0800 (PST)
Received: from omarchy.local (251.red-88-8-12.dynamicip.rima-tde.net.
 [88.8.12.251])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07e52900sm3948505e9.4.2026.12.07.13.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:27:34 -0800 (PST)
Message-ID: <6b1724c6.a2c876c7.11bc6a.087d@mx.google.com>
From: David Fonfria <fonfria.david@gmail.com>
To: alsa-devel@alsa-project.org
Cc: "Liao, Bard" <bard.liao@intel.com>, sound-open-firmware@alsa-project.org
Subject: RE: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
In-Reply-To: 
 <SJ2PR11MB84241DE2C402C08675959C10FF572@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <axTStG5AvgCTTcqJ@gmail.com>
 <SJ2PR11MB84241DE2C402C08675959C10FF572@SJ2PR11MB8424.namprd11.prod.outlook.com>
Date: Mon, 07 Dec 2026 21:27:33 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MailFrom: fonfria.david@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-sound-open-firmware.alsa-project.org-0;
 header-match-sound-open-firmware.alsa-project.org-1; emergency;
 member-moderation
Message-ID-Hash: SNRY5D5W5MDUUZKC7TDU6YCVKBZS4P7H
X-Message-ID-Hash: SNRY5D5W5MDUUZKC7TDU6YCVKBZS4P7H
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SNRY5D5W5MDUUZKC7TDU6YCVKBZS4P7H/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Bard,

Thanks for the pointers. Two answers to your questions, and then a correction
to my own report.

1) The DisCo message is present on the kernel that works, too. This is from
the boot I am running right now (7.2.15-4):

  acpi device:3c: function type only supported as DisCo constant
  acpi device:3e: function type only supported as DisCo constant
  acpi device:39: SDCA function UAJ (type 6) at 0x1
  acpi device:3a: SDCA function SmartMic (type 3) at 0x2
  sof-audio-pci-intel-ptl 0000:00:1f.3: Using function topologies instead int=
el/sof-ipc4-tplg/sof-ptl-dummy.tplg
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 0: intel/sof-ipc4-tp=
lg/sof-sdca-1amp-id2.tplg
  ...
  card 0: sofsoundwire [sof-soundwire], device 2: Speaker (*) []

So the two TAS2783 do not register a SmartAmp function here either - only UAJ
and SmartMic - and the fallback to the default machine driver with function
topologies happens on both kernels; 7.2.15 still loads sdca-1amp-id2 and
creates the Speaker PCM. part_id 0x0000 is also what ACPI declares for both
amps in this working boot, the SoundWire devices are still named

  sdw:0:1:0102:0000:01:9   status=3DAttached
  sdw:0:1:0102:0000:01:c   status=3DAttached

So neither the DisCo message nor the 0x0000 alone is a reliable discriminator
on this board.

2) BIOS and kernels: BIOS is B5605CAA.300 (03/17/2026) on every boot and
fwupdmgr has no firmware update history at all. Neither kernel is stock Arch
"linux": both are linux-omarchy, the kernel built by the Omarchy
distribution (7.2.15-4 and 1:7.3.6-11), without local patches. sof-firmware,
alsa-ucm-conf and the TAS2783 firmware blobs did not change between the
boots.

3) The correction: my "7.2.15 works, 7.3.x does not" framing does not survive
more data. I have per-boot kernel logs, and with the very same 7.2.15-4 build
I get both outcomes:

  7.2.15-4, Dec 5 (before distro update)   machine match, 1amp topology
  7.3.6-11,  Dec 6                         no match, function topologies only
  7.2.15-4, Dec 6 (after distro update)    no match, function topologies only
  7.2.15-4, Dec 7 (distro update reverted) machine match, 1amp topology

The failure follows a distribution update (Omarchy 4.5 -> 4.6, which brought
the 7.3.6 kernel together with userspace changes), not the kernel version:
reverting that update brought audio back on the same 7.2.15 kernel. So this
is a boot-to-boot difference on this machine, and I do not want to send you
after a 7.3 regression that my own logs do not support.

What I still cannot explain is the mechanism. On the failing boots the
default machine driver reports no match and the amp disappears from the
function topology set; on the working boots it keeps it, from identical ACPI
tables. If you have a hunch about what on the driver side could be order- or
timing-sensitive there, I am happy to test it. I still have both kernels and
the previous distro state, and I can supply full dmesg from a failing and a
working boot, acpidump, and the _DSD of both TAS2783 (Address 0x9 and 0xc) so
you can check mipi-sdca-control-0x5-subproperties directly.

And if those properties really are missing mipi-sdca-control-dc-value, the
BIOS route from #5760 is worth having anyway - I just cannot tell yet whether
it is what separates my working and failing boots.

Thanks,
David Fonfria
