Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958F6606A32D
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=bbVSf14i;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UuJnrLad;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Gzg4Zgi3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j20BWUYV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vtWoHUpe
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9BC8A60317;
	Thu,  3 Dec 2026 19:58:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9BC8A60317
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796324303;
	bh=9Ss4M5jLzbq9BRcMmZdMpfdkkt9dI2tWrIiByD0YAas=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=bbVSf14ij+E0z+T2XtCpsgCPmpjls4iicZB3Vr3O0eiEV4AUHtypx2eFyIFzAOQrs
	 xc302kyA/NozzNkoSJxowDc7Sr55yz3LjkpKGoKkODArU2myZ9sJlZMAR3KHguvI+j
	 uqMTbzpcf15zOMmPYvP8Gn/PIB83djctZwgWprrA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ECE39F805FC; Thu,  3 Dec 2026 19:57:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AC3C1F805F8;
	Thu,  3 Dec 2026 19:57:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DAB35F80552; Thu,  3 Dec 2026 19:57:42 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796324261;
	b=la5O8Oy0EojivMMBLkq1nIYjNSsCXkUvmyT5wj7MDxx2sguYn/LmdxXNLnmJXI5sYXbk
	 S7UYTyhc0yVvpJu121X9ug+elfSeSeSDtCFyeXTvAu3DYWMMuRcHiqSMee146hjCOHN3p
	 6SrEESPPU11AmgeDlqfN5SPKrAPwvNeWqD/5GiKppO8AsETpEPU8hLFpYCj8uvs3jtnVJ
	 9vRVQGyr16LVcOr2LFldunQfHLkyGn5h43IhS663JITV1zZbhTJ2I2uWEcDJuRERY2hkw
	 5yc9JWh/cSbr4RRflKvaaj4VjouJjev5onR6UPTWBDFy9MyjRia8ItjpjXwqj1JFZQg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796324261;
	h=DKIM-Signature:DKIM-Signature:DKIM-Signature:DKIM-Signature:Date:
	 Message-ID:From:To:Subject:MIME-Version;
	bh=9Ss4M5jLzbq9BRcMmZdMpfdkkt9dI2tWrIiByD0YAas=;
	b=FEWVM9hZIwTrc5+eEM8yDSsI5W8DIx1svD/yV07cUUKrRm+S8/nvWj29BEHcVwD5FdDt
	 H4ykaaB0dyrQuGUCvUIzBaQWMQljrr2S3rJiLmy+YLTHMdSkgfC6Mguktz3MaKaXH5MCV
	 LkEktAupyaaZAcU2N7/KEYMmebSCJLYCjZKsgddChDXFPXTun2dKsCYgPP+slpI7fI8V5
	 cN/TUz24RXO5OUHAh6SqDH5qH+qa5jUWAyOgvRGQFeGx9jbZ4n1lqVkQz1vg7PjDhzyT+
	 fJBujuOWjaYAURvKnA4xFgg5w4hFV8WKqE+0V5MY6ABdUE7mk6X2sEN3PcrN+0HLdRQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=UuJnrLad;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=Gzg4Zgi3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=j20BWUYV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=vtWoHUpe;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2BB31F80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 19:57:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2BB31F80217
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=UuJnrLad;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=Gzg4Zgi3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de
 header.a=rsa-sha256 header.s=susede2_rsa header.b=j20BWUYV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=vtWoHUpe
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E7F5C374A6;
	Thu,  3 Dec 2026 18:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796324259;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=UuJnrLadJp4W7ZBMXwzRNKBt3TJNSYejRrkfloOSj4lH9tthurWVKdN8If5X4nDHYoeOBs
	Cd2neik43GZlC8f40y/yYvRtrsfMwFaXBUiZ3ra8pMi26sWPB5Sv2Uto+tQoFJkWj5N42P
	KtXoibpujUl5Nz2huRks051YUkbpKdo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796324259;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=Gzg4Zgi37Do8VH9+egfWTZ8eV5qGEEI/vrRdOUwzo2Los7lOhd41LN8XxBA5Wu03hISJFf
	TgIKZitxckJpf6Ag==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=j20BWUYV;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=vtWoHUpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796324258;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=j20BWUYV4M9ZQ0T7jeykfUMFTeQWaGOGhR2dMAhi8QTS4F9e25xtJ16h1AvhDiX9YXyiSs
	0kE00lcWe3OThNWg+BR7LoYkwop4Y14Xu/kzgAsFftyoSiD2J1aUy1snNmN1JYzMn8eGun
	MeAsEae9srJymfAm2CtuseTxCBE4egc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796324258;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=vtWoHUpewe8aeY2EKqy328VP6tZpIfkQOi4hFF7TqzmrG3V1fgfWcT3pyxuLVrjD/moG9m
	CPnyeNBaYwa7lRCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A58381348F;
	Thu,  3 Dec 2026 18:57:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Zdb5HqK7EWt1MwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 18:57:38 +0000
Date: Thu, 03 Dec 2026 19:57:38 +0100
Message-ID: <87v75atcnx.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org
Subject: Re: [GIT PULL] ASoC fixes for v7.4-rc5
In-Reply-To: <4ff48ef22592a3820b724886ede3f438@kernel.org>
References: <4ff48ef22592a3820b724886ede3f438@kernel.org>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,vger.kernel.org,alsa-project.org];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: E7F5C374A6
Message-ID-Hash: S6HMJG7SX5GH4L6YU7AD7UNSXLZDWGZO
X-Message-ID-Hash: S6HMJG7SX5GH4L6YU7AD7UNSXLZDWGZO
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/S6HMJG7SX5GH4L6YU7AD7UNSXLZDWGZO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Thu, 03 Dec 2026 19:26:11 +0100,
Mark Brown wrote:
> 
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:
> 
>   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc5
> 
> for you to fetch changes up to 390cdd61a94732e60f69b435306898baa17f156e:
> 
>   ASoC: nau8822: reprogram PLL after it has been disabled (2026-12-03 10:53:28 +0000)
> 
> ----------------------------------------------------------------
> ASoC: Fixes for v7.4
> 
> A few quirks here, including one that fixes regressions on the Arduino
> Monza which finds it needs special casing with some recent changes in
> the generic card, plus a fix for an issue with PLL reprogramming being
> skipped on nau8822 which broke audio when streams were started and
> stopped quickly.

Pulled now.  Thanks.


Takashi
