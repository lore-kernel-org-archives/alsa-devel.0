Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98133606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QvoapKEG;
	dkim=permerror header.d=proton.me header.i=@proton.me header.a=rsa-sha1 header.s=protonmail2 header.b=WI0SVAIb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1CDDC601FA;
	Wed, 30 Dec 2026 17:32:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1CDDC601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648342;
	bh=+cgsha7QPUbg9YHMzlU4AG3BsAt+1tqiYBBNdOXt0G4=;
	h=Date:To:From:Cc:Subject:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=QvoapKEG9hqaYz5HR/laZDrlRqFHDhRscx4dMKGll6sQamI5FM5zXVpbArfZDzxbs
	 hDtcuJX1L7H17c8reroJLMvv6CPFPtHsPgKS6RD4qW/Lutv+AYfKNGe13gckNhrHfV
	 2QyYcQTsqwcMOq6bJyP8zXfX0eoeHCgMxeEwyS0A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 332B5F80636; Wed, 30 Dec 2026 17:31:38 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 07056F80630;
	Wed, 30 Dec 2026 17:31:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D3CF1F8055B; Thu, 24 Dec 2026 12:04:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798110274;
	b=cGYouOssZ2xv1YMNBFK+1UyD+jdHbqfbeUOcfGZk2z/BxfCg9vgDY5Dpx0ZjOQs2PrUk
	 ythfAMsomenUWSuJKPgBf75S0LjACMNuFOXH/avxePCl/bLgOwYg5nADndoOJuVFKLdVT
	 NWc+iGawI5y92ak1wW8meTlbTETeKW3bxLJedNmNSm20giUgDhj0+xw4JXKLbXxz8obLd
	 wVBSt85YP3hGcb/TEYj3byLMuhTZqM4Z0HyV4HXO3s9QDqjcxk9ailQW/SOwBqLMsJFgZ
	 NlgIS7XU901Nn3IaCnJpSTFCkUci0O500RmlB/jD3Ev3KHnc4Q2661RuQCjJyjNfaSQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798110274;
	h=DKIM-Signature:Date:To:From:Subject:Message-ID:MIME-Version;
	bh=/J2wPUc6oFykF0kavTNzr+8p6hgd1Q+cV/Q0gL6PzUM=;
	b=RwfL5c8Fqyt+NNLRKDk7mNWluTMOf7fIlemsw7l3wryV+YVeXxVgE2ENDaYvcTJmT/gL
	 y0lwKZDSe1dkRxMQ6zV+JXHCE6FAXjvyhQEceQtVOZFMsz81bP6kveykax1TnVsV8KE0i
	 ppsDczD3sJps63dg2he8//gsnz3yCzjUI4eRMlxQ/lGLve3s07waASDzdixlofZledSYu
	 FF1hNEgR1Hx/yluiGnLrKs2v+JWEzCu5LJ+QeODQxy64XlcZLMtM5rEbd9nXZyn2BBEhr
	 X57EMk7ODHg667NVwiN0FgiXC1MDYkgLEe+JUJlpvaE29+P0Ud3zT+fxaXLfQDFShXg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=WI0SVAIb;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch
 [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0D2AFF800D2
	for <alsa-devel@alsa-project.org>; Thu, 24 Dec 2026 12:04:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0D2AFF800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=WI0SVAIb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798110272; x=1798369472;
	bh=/J2wPUc6oFykF0kavTNzr+8p6hgd1Q+cV/Q0gL6PzUM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=WI0SVAIbykRS8UBlg829xCqyliQeI6WGWfdYsYjWlIOgcNTXq4Ft6K0t/MEDyMSAc
	 Jjl4MHvrngKsHRYFdAGHx8ouYWP39o/HqUTSb1wN4CICKJfx9qs3YTGZimYZv6T4qb
	 HRfW3ICYnnlW5SFij0Vf/CYcVoTNj9nFjtlZoojkRX1vigIL7pNcJNeT2o2JLwLPUK
	 NSPfyr2K+hmhQ1viY2sU32gjAu4o22YGlNqcNmKjMlo8DPGWvWQEBPvzkmEKkMZqID
	 qa+uGtkzl4AyRGDD6ADLJuL31s05W/W2w4zfjNQu+vwsYZRwmnbuqbt2/el6FydyWG
	 5uomdVgQM9NXQ==
Date: Thu, 24 Dec 2026 11:04:27 +0000
To: "alsa-devel@alsa-project.org" <alsa-devel@alsa-project.org>
From: nik4tech@proton.me
Cc: "tiwai@suse.de" <tiwai@suse.de>
Subject: [PATCH] ALSA: hda/realtek: Enable jack detection on Minisforum MS-S1
 Max
Message-ID: 
 <J3DJkzUNYLz7MJvTYMMWVQ-KvzMyrFK0ksuSmTXX-uQLJGN1-5x0SRJb59jCgj0ByNyLh1WJjCXygDLNwsO1GmG23UERdLs_JvLiT3drbBg=@proton.me>
Feedback-ID: 98475482:user:proton
X-Pm-Message-ID: 807bd838d5745facc0382671a728132a4ace9857
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MailFrom: nik4tech@proton.me
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: KEZNFUSITAH3GKNJJSLAQPGYVNSBGQN2
X-Message-ID-Hash: KEZNFUSITAH3GKNJJSLAQPGYVNSBGQN2
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:33 +0000
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=utf-8
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/KEZNFUSITAH3GKNJJSLAQPGYVNSBGQN2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

VGhlIGZpcm13YXJlIG9mIHRoZSBNaW5pc2ZvcnVtIE1TLVMxIE1heCBsZWF2ZXMgdGhlIGhlYWRw
aG9uZSBqYWNrCgpkZXRlY3RvciByZXNldCBiaXQgKENPRUYgMHg0YSBiaXQgMTUpIGFzc2VydGVk
IG9uIGl0cyBBTEMyNDUgY29kZWMKCihQQ0kgU1NJRCAxZjRjOmIwMjYpLCBzbyBwaW4gc2Vuc2Ug
b24gTklEIDB4MjEgYWx3YXlzIHJlcG9ydHMgdGhlIGphY2sKCmFzIGFic2VudCBhbmQgdGhlIGhl
YWRwaG9uZSBvdXRwdXQgc3RheXMgdW5hdmFpbGFibGUgdG8gdXNlcnNwYWNlLgoKRW5hYmxlIHRo
ZSBleGlzdGluZyBmaXh1cCBBTEMyNDVfRklYVVBfTUlOSVNGT1JVTV9KQUNLX0RFVEVDVAoKKGNv
bW1pdCA2YmQ4YTU3YzA0NGYgKCJBTFNBOiBoZGEvcmVhbHRlazogRW5hYmxlIGphY2sgZGV0ZWN0
aW9uIG9uCgpNaW5pc2ZvcnVtIEFJIFgxIFBybyIpKSBmb3IgdGhpcyBib2FyZCdzIHN1YnN5c3Rl
bSBpZC4KClRlc3RlZCBvbiBhIE1pbmlzZm9ydW0gTVMtUzEgTUFYIChib2FyZCAiU0hXU0EiKSwg
a2VybmVsIDcuMy4xMDoKCiJIZWFkcGhvbmUgSmFjayIgbm93IHRvZ2dsZXMgb24gcGh5c2ljYWwg
cGx1Zy91bnBsdWcgYW5kIFBpcGVXaXJlCgpzd2l0Y2hlcyBvdXRwdXQgYXV0b21hdGljYWxseS4g
VGhlIGZpeHVwIHdhcyBmaXJzdCB2ZXJpZmllZCBvbiB0aGlzCgptYWNoaW5lIHRocm91Z2ggdGhl
IDFmNGM6YjAyMCBtb2RlbCBhbGlhcy4KClNpZ25lZC1vZmYtYnk6IG5pazR0ZWNoIDxuaWs0dGVj
aEBwcm90b24ubWU+CgotLS0KCnNvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYyB8IDIg
KysKCjEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9zb3VuZC9o
ZGEvY29kZWNzL3JlYWx0ZWsvYWxjMjY5LmMgYi9zb3VuZC9oZGEvY29kZWNzL3JlYWx0ZWsvYWxj
MjY5LmMKCmluZGV4IDUyMmVmZDUuLjYyNjQ1ZTMgMTAwNjQ0CgotLS0gYS9zb3VuZC9oZGEvY29k
ZWNzL3JlYWx0ZWsvYWxjMjY5LmMKCisrKyBiL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMy
NjkuYwoKQEAgLTg4MTIsNiArODgxMiw4IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgaGRhX3F1aXJr
IGFsYzI2OV9maXh1cF90YmxbXSA9IHsKClNORF9QQ0lfUVVJUksoMHgxZjRjLCAweGIwMjAsICJN
aW5pc2ZvcnVtIEFJIFgxIFBybyIsCgpBTEMyNDVfRklYVVBfTUlOSVNGT1JVTV9KQUNLX0RFVEVD
VCksCgpTTkRfUENJX1FVSVJLKDB4MWY0YywgMHhiMDIyLCAiTWluaXNmb3J1bSBBSSBYMSIsIEFM
QzI0NV9GSVhVUF9NSU5JU0ZPUlVNX0pBQ0tfREVURUNUKSwKCisgU05EX1BDSV9RVUlSSygweDFm
NGMsIDB4YjAyNiwgIk1pbmlzZm9ydW0gTVMtUzEgTWF4IiwKCisgQUxDMjQ1X0ZJWFVQX01JTklT
Rk9SVU1fSkFDS19ERVRFQ1QpLAoKU05EX1BDSV9RVUlSSygweDFmNGMsIDB4ZTAwMSwgIk1pbmlz
Zm9ydW0gVjMgKFNFKSIsCgpBTEMyNDVfRklYVVBfTUlOSVNGT1JVTV9WM19NSUNfTk9fUFJFU0VO
Q0UpLAoKU05EX1BDSV9RVUlSSygweDFmNjYsIDB4MDEwNSwgIkF5YW5lbyBQb3J0YWJsZSBHYW1l
IFBsYXllciIsIEFMQzI4N19GSVhVUF9DUzM1TDQxX0kyQ18yKSwKCi0tCgoyLjU2LjEKClNlbnQg
d2l0aCBbUHJvdG9uIE1haWxdKGh0dHBzOi8vcHJvdG9uLm1lL21haWwvaG9tZSkgc2VjdXJlIGVt
YWlsLg==
