Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A121C606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=YVBCXqSa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5Z1zyf
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DC79B60202;
	Wed, 30 Dec 2026 17:31:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DC79B60202
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648321;
	bh=fwNsnWjb24aqvdp8Wr4wmcwYdOTBXYxaG10/M9VWyww=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=YVBCXqSaelXe6OCALsxb1aAUsn/cY1kCFuvnZ8u+pv4kDVI7xZu+U3ivzuACn8RQe
	 M171N9jKvJDFEiFuHNprudSepZ2lTD9ptrVzsadhNbFgHrNLSEGlfTHSBi8rtMMLev
	 fRM0PPdG4NbmgvRJgharPzGKuw21eGErbFkgwQhA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 369F8F80604; Wed, 30 Dec 2026 17:31:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DEF66F805FD;
	Wed, 30 Dec 2026 17:31:30 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0DB52F801F5; Wed, 23 Dec 2026 21:15:35 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1798056934;
	b=X4fJsDocbmsPOR/ctTkXdABU8FlMGlFERotuQhHGbiiLN0+wyTJVpZ45fUUAE9qfbntB
	 hbOPJOcNeNXzh7xRfmnaLr6Nti5TtvA5GFvg/0PeQNIFgU2KpAoE+6Uq+/l2+EwfUgrBy
	 WnZHWWd+hQtx/iaFuI2YjTYRMO3Ea5iZYqGd91BQYdQLXNbR+CApyApCTzBuTsGyHreD7
	 22F0W15an0G44RB2x22epuQ/QRoDmDpnKXFStEMMelStikZZ01mtkeO/ad0K8OvpYHhir
	 Jlldl7dADJKSvF7t/dAUlPlAjnHJYVY4kFE5I5zlPJChDTO0ZQnlANcUoCoH9481f2g==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798056934;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=fwNsnWjb24aqvdp8Wr4wmcwYdOTBXYxaG10/M9VWyww=;
	b=Kg0z6YdOYDmaOEXwcFk/VnFIVZ+Xy4xV3Vz9b0165mKMfkfqYgCPVbC1kyLhdem69Xqr
	 4vWYdHBEd9u8EQDfD6FXL7Ag+TyQ5qgIAxJyrnru/E5pt6/cOa94Ql+mE5gKc57vRNmqQ
	 ekrOq3grvhV2GX/eYp+r7gdbg63Vl8Km0SHCqLXSTbOvj+wlVqZKfcI5qHZgVUs+zR7Vz
	 VlNPHu/pdnHRlD/gmyX4kIiQ70Qr0D/6/R/Sn4pF423y0SLePbNmY+LqKEULR7CCMWhF9
	 nPjxXhva83mIXydV3dcHfjg0cL6/HkzGErgcAuBJkEoj/Qi6OY86ZGOO0bVNEEZjPCw==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Lt5Z1zyf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 622E8F8012B
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 21:15:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 622E8F8012B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Lt5Z1zyf
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6d02bc3dc44so2210642a12.0
        for <alsa-devel@alsa-project.org>;
 Wed, 23 Dec 2026 12:15:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798056932; cv=none;
        d=google.com; s=arc-20260327;
        b=VN6Tbr9uBANL3CSeNsA5XQITYg0U/HqdDOryxXucI206ABuaOmPSkK95JrNSTydLZW
         Bh/b/FLVwJvqjt9rGAUcwyCKzZzMiN9bS+EykuHKGiryCxYprRzqwXUKOtUhpGD6XqvZ
         ZD+LkBlLbuJu+bwuACGZ1ng+HDRABDw1OOl5MtYe+i+Ka/aWUq2Er0j7u1zIvlyfOf8J
         wzcCuwYSnuJoaQ6cv6fzLWkJG9hpC8GsLOSAX7mVhOc+/ORycrbrHazXjNIMKdEfWLpW
         /G69jEOv55Us9V0Rxb7qtGzL8HvdEsjG7+KsR9iH+3+962qmMHvIqk2JNYGx9j5/UfTb
         8Pdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        fh=yz9zlhi2wqL7/lOZgv4e/hr7ygVLgMd52J4jG2GflO8=;
        b=EJ9U2YkNEpdmpfglaIsdCEQE+HQEmh/+rAuk6FOl6nwWigdrh8Mw0JUIWsQVAJQstB
         ACFATdLR5ygaMBFQG6QAAGEwjycHR8ujdAefynYh8JSLL8Ac5vcr0v09tw9oO9InMwCf
         YpKCPypmmoptYqXwOcAUpIhm4BWycgD1RpJUnmWTrvKUSHAoGGAmM18WFgYktwoDyxJe
         BKTyr36XnUfsoSdrQX915sxRYGh+40fMQawMKRhgjbD4YxcHKOtWpipKzZWEcmsVZhjL
         R/cTCNU1bfvqTqFMpNdsM9RKaRi3Y+S+9vyEnjcrJ8SLFYmTUk9ppXq9rJejBS2sofyu
         YU4g==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056932; x=1798661732;
 darn=alsa-project.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=Lt5Z1zyfyiS16uVke7hUGEAthsWdm8t0BPtDRUmicEaFOGb8uulbGe2j020bfyxWcJ
         QDI9yTbHKIgQUDtngkvXCd6rdh970sjfvZ2rS4KCYFyEE96CdniZH70OAxx2nJudIrsr
         xJNi1wBMF2KTnBwWpOgkS36j+vSZ4AJ5V28FVa/idu3GqWihvTmxy/bKRnBMzHQVRzEQ
         LGINFSSeegj/tqsgoyYM43EbX2CEZnlJe7mhnsSNzlQqCpTU41dZ3221MZhawOCRlc8M
         8uhRknVTKAk3vsmNLwP+pV7YVS5f+DQru+h8TtnHYRv454c/TTBCGnxtSj/DciqZOdAR
         A+MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056932; x=1798661732;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=Nt4314vkGCNIN/oatGzILQoBAzjp3NIRtm7CnPMRmwkdxuUFSqTF9npC7pEOhcU4St
         3kpKVnmD8ZKX6quTZ1+SITbVfGOYbnWKFWyCXcX04GC6Te51cwctc6biXoJ+TIb68DAT
         qTmip6Z+v2rOpwS+qdiIHDTK8WESh9vZBMGhTow+uNJIfsvTTkolOHaSdi7Cakf4jz++
         MdUVsbo+/iNBQ6bUCWx64e5oE7dubQe3bVoaIxHudCDeDNf2c+nQ2OCCNmY8jvQ3k0p2
         KZaFtd7u0zMASgdRG1AfN3MYTdPNXQCEiznEWCyHfKkxbJDLcjVkrFrBoHTG25gCnyyc
         lxJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ1KUqflYGELvlOiaeMuw/tmBQ9zjZvCLMNZ/617WV5KCcljMIP+48nK/bbRRXeO74bX+gasmDOrDV@alsa-project.org
X-Gm-Message-State: AB4q+uGbFc1ljggaX6oBWSPgiowY+nltqs7MfBeQ3kJjZ3M1UhKxrNEz
	KUZyktkrGaRom4IVMl0axUei2Vc0opR3bM6QTrsvk2Sckloaectm/PSTOvUsnREif8vRufNRFmt
	mr44yYh35coMbKrbXHyxuUdA9ALF2jKc=
X-Gm-Gg: AZFdTZd3MV5sV/JQAlnkqkq6/YH8PG6kAsT746oPzjb3hpn2fdbJCRVFc85B5u2yEv7
	liW50DMPR6bsZWT1OMW36Qy+cq/fDoEKc7LG4leC7iGzzSvr+qONSViPvnSLMNyjeVQH622t9nf
	YRQcf5+KuzV2p7QIDIzmvA/V3MSI8qR20Vmn3Clgo8rz4l2rXw3hR/vOnomXEw1SVCwlGzv6zy2
	VS4PEmfCR7wW5nLL/WnOAIB+vCEQfqP7VgGjkSwfODAYk10cx+lEvB5MwvcJz83iEzC5iGiBTZC
	WShJhPpl3Yp2mxJOBKIi3KQkO5FNuG/sBskzLAZ1PukAS9yqrIYrRDR5nw4Avfdc9/9CVTj7cyE
	Wk/jsiemDFAUXMNmzafG/lQWKxUNIASNIuYOu0SMYuikQIMOU63nG2x08
X-Received: by 2002:a05:6402:3717:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6d2ff300e76mr3992155a12.8.1798056932171; Wed, 23 Dec 2026
 12:15:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-200-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-200-sashal@kernel.org>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?=
 <alex0plays007@gmail.com>
Date: Wed, 23 Dec 2026 22:15:20 +0200
X-Gm-Features: Aa3M54qvPKWQeFpYwbsH7qeVah7GN-0-sLXuUiLVbYnDsLlOKLH4G50mmwj7HCo
Message-ID: 
 <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Fix quiet speakers on
 HP 250 G6
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org,
	Zhang Heng <zhangheng@kylinos.cn>, Takashi Iwai <tiwai@suse.de>,
 perex@perex.cz, tiwai@suse.com,
	alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: alex0plays007@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: JDJU6S5ORRDCUGQLPHINDLZV2D3G6FUM
X-Message-ID-Hash: JDJU6S5ORRDCUGQLPHINDLZV2D3G6FUM
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JDJU6S5ORRDCUGQLPHINDLZV2D3G6FUM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Mon, Dec 21, 2026 at 11:51:55AM -0500, Sasha Levin wrote:
> Hardware testing of the chained form and the physical LED outcome
> remain unverified.

I tested both forms on the affected HP 250 G6 (103c:832e), 7.4-rc5:

1) Upstream commit as is (no chain):
   - speakers: fixed, coefficients applied as expected;
   - mute LED: broken. The fixup is now picked by PCI SSID, so
     ALC269_FIXUP_HP_MUTE_LED_MIC1 is not applied and the hda::mute
     LED device is not created.

2) With .chained = true, .chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1:
   - speakers: fixed, same coefficients;
   - mute LED: works again, follows Master mute and zero volume.

For reference, on 7.3.7 without the patch the LED works via the pin
match (ALC269_FIXUP_HP_MUTE_LED_MIC1).

So please take the chained version for stable:

Tested-by: Shredrum <alex0plays007@gmail.com>

Mainline (7.4) has the unchained version and needs the same chain as
a follow-up fix.

Zhang Heng, Takashi: should I send the follow-up patch for mainline,
or would you prefer to take care of it?
