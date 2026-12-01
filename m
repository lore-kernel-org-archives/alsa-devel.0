Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48753606A31A
	for <alsa-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RrCQNTu5;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e5NY0+Rh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e5NY0+Rh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 057B56021E;
	Tue,  1 Dec 2026 08:55:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 057B56021E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796111746;
	bh=os169AbuZDYnDI0PnrLhe99tIhDf5F4WNUrcJl2mFWo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RrCQNTu5b95ANCSp21vQxTFrPQuGEmPcUf51eIdfIxXNhX3rmJXq0bGg9sOx2vUPs
	 fd6e8bNrmPnTD7nk2lVb+06ROpWaHzY2uiPYP8jS/lRT7eEqzMfwCxtm5/Th10gBK1
	 ohQqDMXRnDwNtqUnADbCG+CL8tm2y6ptgCAUB3VE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DEC19F805FC; Tue,  1 Dec 2026 08:55:10 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A9651F805F3;
	Tue,  1 Dec 2026 08:55:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 49A28F80537; Tue,  1 Dec 2026 08:55:03 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796111699;
	b=YuArmygFTC7ni/i6f2QsZp90vbWNvGdB35HNwxi5roUCL7T9YRTtr/ZkkVTiR2vR1DBB
	 IY2Sx/r1qsBn3c3kpoOVdVIA2KMT/t9N5u4aNzTMzgWffmTAGHlG7bPYTEKcgRb2ohS7v
	 irxaQ9q/3iazimmPL6xeXSwKTH/hIZQLuSb3u1SdAYSaU2rC60exrvaJczz/4x8IwLXXc
	 pH5RW/t2sv0dphpc0hHR8x1A/Oq2o0BsbRH9vi69Rf8pz5gX3+nlNsUjJaqXSuDOBLBJd
	 8qRbnFk2UvbQwG6+PinXI6pBZZwyrLsXFBGWb1yywoEGFU90ihb73hjk16hPBKpsrPw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796111699;
	h=DKIM-Signature:DKIM-Signature:DKIM-Signature:DKIM-Signature:Date:
	 Message-ID:From:To:Subject:MIME-Version;
	bh=os169AbuZDYnDI0PnrLhe99tIhDf5F4WNUrcJl2mFWo=;
	b=is5/Kc5rlVJS0gsX51vsDz2PtPjS1T6WLlsJTc0nskVN2KTlWQoaLzGrzbwC8oxB9HL3
	 j5wVQyhqdtWSPUEMhPSnbAHuzeFS+FOW/hpFy0GQORDd/XwNex0T69O4tuudHt1B5WNzM
	 5ivLOQmZMh5qYNDYxk2glpgQhBsPqgphON3cTWTZWauV3U60umapmJG9DtqKPCpl5gEvP
	 nGzniFQnSe2PZNOuxxGp3Nt5zDcWKXEmc+LGdv8Q8Ecsz97yXEXoDd3kXHR1XT9mTwGRQ
	 yqFVD7Hp6wXILMFSRktWrKlMjEMJx3Tl5sTiPbt2/lTAPd4Lj1/nC/W+T++pvi6I2lw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=e5NY0+Rh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=e5NY0+Rh;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DE20DF8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 08:54:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DE20DF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=e5NY0+Rh;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de
 header.a=rsa-sha256 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=e5NY0+Rh
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AFFC01F78A;
	Tue,  1 Dec 2026 07:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796111696;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=JFwRR8THveUIstxzxWtl7dRl0e+aI8sGThuIjEg8fXSWDb0c0hKMEtgkislyKbQbe41xw2
	oMXQsTNHcwea5oHdUOW7T7HQyeXHj870mNa6um3At5usyLj1ZrITlf2TneV6MU/RLk5hBp
	SJoUvhE+3DaiEkn2SKvAeZ2jyuGc/mU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111696;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=e5NY0+RhRy9Q6SHuOQHBi/4tOEM2i81x9Dkk/s0+/lQQhcORB5LHx9YjWQvnCfGCm3OSR0
	ikRwhPbFDxbGd1DQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796111696;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=JFwRR8THveUIstxzxWtl7dRl0e+aI8sGThuIjEg8fXSWDb0c0hKMEtgkislyKbQbe41xw2
	oMXQsTNHcwea5oHdUOW7T7HQyeXHj870mNa6um3At5usyLj1ZrITlf2TneV6MU/RLk5hBp
	SJoUvhE+3DaiEkn2SKvAeZ2jyuGc/mU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111696;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=e5NY0+RhRy9Q6SHuOQHBi/4tOEM2i81x9Dkk/s0+/lQQhcORB5LHx9YjWQvnCfGCm3OSR0
	ikRwhPbFDxbGd1DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 711C2134E9;
	Tue,  1 Dec 2026 07:54:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wZE9ElB9Dmt8MAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:54:56 +0000
Date: Tue, 01 Dec 2026 08:54:55 +0100
Message-ID: <875wxd1lm8.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Alexander Selishchev <alexanderselishchev@gmail.com>
Cc: alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion
 14-dv0xxx
In-Reply-To: <20261128215544.7127-1-alexanderselishchev@gmail.com>
References: <20261128215544.7127-1-alexanderselishchev@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
Message-ID-Hash: YYYDHYKP45D2RIPN2YK34BCHYC5RT3LJ
X-Message-ID-Hash: YYYDHYKP45D2RIPN2YK34BCHYC5RT3LJ
X-MailFrom: tiwai@suse.de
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YYYDHYKP45D2RIPN2YK34BCHYC5RT3LJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Sat, 28 Nov 2026 22:55:44 +0100,
Alexander Selishchev wrote:
> 
> Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0xxx (PCI SSID 103c:87c9) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.
> 
> Signed-off-by: Alexander Selishchev <alexanderselishchev@gmail.com>

Applied now.  Thanks.


Takashi
