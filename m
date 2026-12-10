Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6C3606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aTj5tSfb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sjue9XFs;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sjue9XFs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id ED9AA60234;
	Thu, 10 Dec 2026 09:33:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz ED9AA60234
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796891632;
	bh=/Xrtjkpy+SD3KaZv0IcJfCkhcR2UAjZDNGRUQWUlkNI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=aTj5tSfb4QH3CLgvkAgbtRvwAv+vbSONQc96h2B/tWp5GLRH4N2yFcPHAW8+unXDo
	 yLgiXlxA12vwnRsLZf/ztu5cCV5ufa7i63guVm291mvCfwBsCUf8ypsQNu65L8AQDv
	 lnuDnTknAdkOVS8fa9B8bJj9B/8uErVXb2kiI7z0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ADCE9F806C0; Thu, 10 Dec 2026 09:33:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5A03BF806C1;
	Thu, 10 Dec 2026 09:33:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 758D3F804D6; Thu, 10 Dec 2026 09:33:14 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796891590;
	b=lzVpMaJq2DMGaltOwz63ibJK2IRGSecI0TG1QM+EZ3RmnMEz+M0Q1QJpCdeTRH3MFM9C
	 oBP3/XDYadLlonPdeQuaTvl/WMdliA+jgD19sgHhRPVESbnMCs+BZlC9szCaaVGNeaPrg
	 OiTOFgU7gd74cwsqbPl3mHrAxhzR7uK4tnMl879V/yIZ5L0aOHiLFvLOCU/kENdyxiK8r
	 MUVQTA9S5OJUW5GYVmQrO+zJfj9p8myROyAqXskhXNfOqIwQTn6gbc3Y1XdOjiw80vnxq
	 Twz66OeGV2kdMYMDS/LuwsUGJy7084VaJPV4nzs6et8OnAEMRxfuTTJyNatCxu0D+Xg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796891590;
	h=DKIM-Signature:DKIM-Signature:DKIM-Signature:DKIM-Signature:Date:
	 Message-ID:From:To:Subject:MIME-Version;
	bh=/Xrtjkpy+SD3KaZv0IcJfCkhcR2UAjZDNGRUQWUlkNI=;
	b=lDE/4Kx8XQ1PGX9wY+ARodQ/VCkCFJJtWYKdLhIALCs4L1AaOLGxgVjJT+QeASrPWFUO
	 TsMRfrc637oLmYHa+JWjsXH8eLTDX5p8RQ9TxmF80gRxFhreztCMmhKwoHkcwYcdMw/aQ
	 csbFx1+mDlp+1csjrY6cerNL71ljbPdSlK1QQexQUbTqcm4BrU0vdNm1FjivLBwd3FR+e
	 YWtcIVHqRZvFs1E04T7842wgV/GT9CyZmNMAvlvNYwnDvsifC6t1DFTEUv3DMmheNrYNF
	 oMzEdjTPiSZzIbazLUCrCrOa32VsEqagH2cqYE1SsPrvPvLi80wGgKnlK/6pqxmEcMg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=Sjue9XFs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=Sjue9XFs;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 52C22F8021D
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 09:33:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 52C22F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=Sjue9XFs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de
 header.a=rsa-sha256 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=Sjue9XFs
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3FA651F848;
	Thu, 10 Dec 2026 08:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796891588;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=lguoCUPBCLIPXEJYmPjl4ut3RpHkF5QEgPlhWpLt6RTqW6PNp2wxyPVNdF6X57VnRd8842
	5PSVsvu6SRFG5SI1NadAw9Rvguj1d4U+iflQ0wwKeOuVhPneRGUuUEL0dDX3+ruosQKBTR
	LrxY9AdVQwqZdCFmNw0J/qmIDPP+Y/Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891588;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=Sjue9XFsmNJX1FCPN2Wdq4InboJ1JdQHQiAirUiUfphombuhSVPYXeil+jEv1qq03FFOmM
	5u9iaiwxf0btPsBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=lguoCUPB;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Sjue9XFs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796891588;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=lguoCUPBCLIPXEJYmPjl4ut3RpHkF5QEgPlhWpLt6RTqW6PNp2wxyPVNdF6X57VnRd8842
	5PSVsvu6SRFG5SI1NadAw9Rvguj1d4U+iflQ0wwKeOuVhPneRGUuUEL0dDX3+ruosQKBTR
	LrxY9AdVQwqZdCFmNw0J/qmIDPP+Y/Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891588;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=Sjue9XFsmNJX1FCPN2Wdq4InboJ1JdQHQiAirUiUfphombuhSVPYXeil+jEv1qq03FFOmM
	5u9iaiwxf0btPsBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F38A713527;
	Thu, 10 Dec 2026 08:33:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HMeTL8NjGmt/aQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:33:07 +0000
Date: Thu, 10 Dec 2026 09:33:07 +0100
Message-ID: <871p7pa62k.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org
Subject: Re: [GIT PULL] ASoC fixes for v7.4-rc6
In-Reply-To: <30b6c00b7c5f70fa8f19a8b013cca2bb@kernel.org>
References: <30b6c00b7c5f70fa8f19a8b013cca2bb@kernel.org>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,vger.kernel.org,alsa-project.org];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 3FA651F848
Message-ID-Hash: CQE6ZWUSZD5GV5EM6ROVA5XTN3INFMY6
X-Message-ID-Hash: CQE6ZWUSZD5GV5EM6ROVA5XTN3INFMY6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CQE6ZWUSZD5GV5EM6ROVA5XTN3INFMY6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Wed, 09 Dec 2026 23:27:45 +0100,
Mark Brown wrote:
> 
> The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:
> 
>   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc6
> 
> for you to fetch changes up to 3bb8ef7119298ae3e24cc787d719dd79b60546e1:
> 
>   ASoC: tas2781: Fix wrong config count used in fw header parsing (2026-12-09 17:31:47 +0000)
> 
> ----------------------------------------------------------------
> ASoC: Fixes for v7.4
> 
> This is actually mostly quirks, though we do have a couple of bug fixes
> for TAS2738 and RT712 which were causing regressions in real systems
> along with some Qualcomm and TAS2781 overflow fixes.

Pulled now.  Thanks.


Takashi
