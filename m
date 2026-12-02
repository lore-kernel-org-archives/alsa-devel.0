Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76960606A680
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ja7sjQ3u;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XcyKqZn1
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E388A6057B;
	Wed,  2 Dec 2026 12:09:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E388A6057B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209801;
	bh=v9TJHd07DPb/bftraN2v7oYUtjnKiVd/CY8BT83F2jg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ja7sjQ3ui9JZC1dZXcpypxq9d095X8XrMk4e+s76FZcx/I8H5y05COsYzDgmHv2yZ
	 2MtnxP1luIx1ct5JGhTB8WbKaKEc8GFCrH6deuIc/xqgCQ0aZeU89JrHLVshyZfCmj
	 Bd5jmtWFelrqoMbx0/+vGXda0scTGLOlWaX6rt4Q=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A5607F80602; Wed,  2 Dec 2026 12:09:27 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 73A22F805FE;
	Wed,  2 Dec 2026 12:09:27 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 44F26F805EC; Wed,  2 Dec 2026 12:09:20 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796209733;
	b=cha5fAwwD5Rmz3SEM4VICmdsxyo/Pa5QU3HKWaP/RUEVq0FAfOEMM63SnUybPVTbGsO/
	 wYrsCJJkQ0Izj+dIzXx34O0Tk+6Ytv8L7lita6EjqvRKWoLpBXcm6r2s9Pq5vref2xRxW
	 2LUfwGM5hHqgTiPCGf6DrIEC8fLXAPihCCsluHlYrJpXXfiiYGPS0A+BqThSEobF9rE5z
	 nn+oExncmqpiFw2/4e15OEyZbAG6ko6BRfY2lENbYE5zRVLpgcdZiw9i94+DUWP63EGIM
	 WFlEbjECNR/hiEd/77Y7+I/SoqKW3bt0HI7u99M6hJXs5JdfDgULmVa+ec8iauV+MtA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796209733;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=v9TJHd07DPb/bftraN2v7oYUtjnKiVd/CY8BT83F2jg=;
	b=Y7bwGgg/CgcwcW88lkOMMx6nm6lW+etuWydTFjORRS/1/i0Btwz5KHI+9VUoQAtb0vRu
	 3bVm7uNtoe1HWrQZFpM9QBBaUKCvaldh3gn6hvmGrbqGGF9e1mRBoUSAVLO7CIcbS1uGO
	 hhyMTcxo4j1q+Q4GMY3sr0+oGUqhrwUx1ci2oZ+24fOXnH1ILRKe+/j8esEbcpUWuw7xY
	 aeIIoMnBmAcj9DvguyTghp96pKemFbYCvRBJUXKcsHAwaHtpU0BdsEWD0zbAVrmHL/Oz+
	 AAcPC2/eimluQrh2DS9JwOS4wfsSHTNdyiDXieQs+5FS0UELMBcs6z3mPhiJ7+umHxQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org
 header.a=rsa-sha256 header.s=korg header.b=XcyKqZn1;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1B380F805FD
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 12:08:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1B380F805FD
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org
 header.a=rsa-sha256 header.s=korg header.b=XcyKqZn1
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A32E740204;
	Wed,  2 Dec 2026 11:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03BDD1F00893;
	Wed,  2 Dec 2026 11:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796209728;
	bh=pVR/J47wljYbLrbPEaWF9QxMVup/0zehk4WZIVm+M8w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XcyKqZn1x1zgeM7uCfe/bCSDXX+hNONfIISrwAK8wjdUfNe79lyiWryzG4Z1Z4qTx
	 PBZIqct6doe5qT59HqkCpRzaCKJgZFn/fxurFQ373yY8z2WHv8Z4oH/Ga/HoR5jgWN
	 z92duwW9dPilvzTsRbEEneN2BrDArflMSjR4jcBo=
Date: Wed, 2 Dec 2026 12:08:46 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: =?iso-8859-1?Q?Pr=E9nom=3F?= Ahmed <ahmedabdelmoumen05@gmail.com>
Cc: security@kernel.org, tiwai@suse.de, perex@perex.cz,
	alsa-devel@alsa-project.org
Subject: Re: ALSA PCM: 3 vulnerabilities in OSS mmap path (mmap_count bypass
 + PAGE_ALIGN gap + error path UAF)
Message-ID: <2026120214-patient-supper-d16c@gregkh>
References: 
 <CAN+TWHTsfojw05_arBe+cv5L=TK3m0fUttXBWTAva9jv61JP8A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: 
 <CAN+TWHTsfojw05_arBe+cv5L=TK3m0fUttXBWTAva9jv61JP8A@mail.gmail.com>
Message-ID-Hash: BG5JSY6HS2HWF26PHB5P6SUVXOF2QUKK
X-Message-ID-Hash: BG5JSY6HS2HWF26PHB5P6SUVXOF2QUKK
X-MailFrom: gregkh@linuxfoundation.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BG5JSY6HS2HWF26PHB5P6SUVXOF2QUKK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Wed, Dec 02, 2026 at 10:26:45AM +0000, Prénom? Ahmed wrote:
> Hey folks,
> 
> I'm Ahmed Abdelmoemen (bohmiiidd) — I've been poking around the ALSA PCM
> subsystem and found three bugs in the OSS compatibility layer that chain
> together into a local privilege escalation path. I figured I should report
> them properly rather than sit on them.
> 
> Bugs 1 and 2 are confirmed in QEMU on kernel 7.3.7 (latest stable, x86-64).
> Bug 3 is a clear code-level vuln whose trigger needs specific hardware
> (explained below).
> 
> This repository is currently private because it contains root-level exploit
> code and five exploitation chains.
> 
> Let me know if you need any additional details. I can add the Linux kernel
> team as contributors or share the repository access details directly in
> this email.

You sent this to a public list, so it's obviously a public issue now, no
need to get security@kernel.org involved, just send patches for these
issues now please.

thanks,

greg k-h
