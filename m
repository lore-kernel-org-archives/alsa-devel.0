Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D61606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=suS7QL4Q;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ndIbxrb2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aSgHp/gd;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XHojbgEt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TBV1fLUH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 48ACA60239;
	Thu, 10 Dec 2026 09:42:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 48ACA60239
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796892139;
	bh=5bFr7JJs/ayTTGV3MIhjpFnh9odxRqCoHLm5yTZroBA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=suS7QL4QfyygQKcBrKkX3nbCv7NtfrjDyfZvVTKIoDw/GmRQvst2VscXkEOxP2T5q
	 v/JNQ7w3SN7Iw1CwOhEQrY+QHRVVgvKFW68Fb5jSFRsVzITk4oGa/cLxIah7wSeRQR
	 p4kYhcZ7QNAz6XTHGWbcgM3wUD/40KKLvec4Kj6k=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 51257F806C1; Thu, 10 Dec 2026 09:41:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 04619F806BF;
	Thu, 10 Dec 2026 09:41:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3DAC2F8026A; Thu, 10 Dec 2026 09:41:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796892096;
	b=lbKjhMVELvUGMyBJ8hbCS/WkASM5vm1EAmStXwjC/3ToqPOTOdZAFzc46K3jQ/HE2/dh
	 I3r1edXYaAaEriKi8cfqdAY6TE8wSTQrm1EDx3Q7ZGsnFmP7jHD4fE2Ag8pOtgQDMpfO1
	 tlkInX/+pfthTJBc7LHkScrlpT2fW7pNE2CsYw7UDE1mXxFmAd8brkQfSP/OTHiaKS+Zz
	 LtqPTSV9hwQUavtjXw6N3BRII6eueVSCDERWUgQxeQcytGd2mD34D0n9RKq7bYcmS3FXT
	 lsMd2E526JPa3DBssstmC02kg4XtoQHiG2f0Pjd5XnrmbMAJbP1mIju4PjA1VovCoUA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796892096;
	h=DKIM-Signature:DKIM-Signature:DKIM-Signature:DKIM-Signature:Date:
	 Message-ID:From:To:Subject:MIME-Version;
	bh=5bFr7JJs/ayTTGV3MIhjpFnh9odxRqCoHLm5yTZroBA=;
	b=poVos7gy6DfF2Lp9Wjk7jglrdRb/SruWBKmTVlc+1BJW5FuW6gkyLp5uSuDeuHk/zZso
	 TdYJWmWacHUBdHET70Gtyz8u2Qv3XyxJJ0L23FSbJky+gBlMkmk8doKvEFn1qnQrtmrPF
	 tsxijBkRuoALYp1ntl3j+kF0x2WOyXeweZdV8ZuKo346TMQVs7mZv5g2OI1LBgmPdJ6Sd
	 NOXVEvQVI312kPv3R3XcN/yeN5PoX5RRnTy0g3tpGfidU9Sm6B592GOtoJVQ4yZJasXrR
	 gxjoFx+luludXMt8mX+lNcV2zhIvGoKXndqsdS2mkFHqIuUP5DMAwG6WDfZcmtnDySg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=ndIbxrb2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b="aSgHp/gd";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=XHojbgEt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=TBV1fLUH;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0876CF8021D
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 09:41:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0876CF8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256
 header.s=susede2_rsa header.b=ndIbxrb2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=aSgHp/gd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de
 header.a=rsa-sha256 header.s=susede2_rsa header.b=XHojbgEt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256
 header.s=susede2_ed25519 header.b=TBV1fLUH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id AF97821EA2;
	Thu, 10 Dec 2026 08:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796892093;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KM0Qs3ShyBfVnw03+HGDqUO/VFZEJChUuymcwo9vbU0=;
	b=ndIbxrb2Jt4F+iFUTA7aUZLoVIoVBbaLGVHE2nxZRSf+8suiuXndv+lZgJU3YJKT+5/6KK
	ByN2q7X7Y7WM2XRN5wvYqvboBKnLGTNiNywumobKJHq8WRrLm78HiEReF2TUUtcy8amJ+K
	7q25u5STuMjGMWSi1j/JAMmk6FYdF8Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796892093;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KM0Qs3ShyBfVnw03+HGDqUO/VFZEJChUuymcwo9vbU0=;
	b=aSgHp/gdiilJP9NjWBGUdcoHrAqxpJDEC05ys0Hvaf7TSY+PSLtnavFcriT56Et8QDT1S7
	wYoRfDxhg8wd8bDg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_rsa;
	t=1796892092;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KM0Qs3ShyBfVnw03+HGDqUO/VFZEJChUuymcwo9vbU0=;
	b=XHojbgEt23KuSlfbbtYAdynBLbz6A6f5Cm5xbFk9tKVvQVl2QOUzzc8ai+myYgmGENLQwb
	l0f/pmxERM2VE2zYU2ZqadPGx81xYv5X7gGnbbIyP4CA2Fc3BgQsIEdVNu4nztDtgrT5pa
	v6ppxA3vxQM0BQkGCDvwgrobfYzth4g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796892092;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KM0Qs3ShyBfVnw03+HGDqUO/VFZEJChUuymcwo9vbU0=;
	b=TBV1fLUHGYeAJc4FLME3dZEbQ9ZDk0pDCdhWL/8NSFHEBcdXOQ5wc1ttVCyn+gZTdFeXPu
	zAi+0OQOVX4yJzBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 54E0513527;
	Thu, 10 Dec 2026 08:41:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 53ynCrxlGmvpcQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:41:32 +0000
Date: Thu, 10 Dec 2026 09:41:31 +0100
Message-ID: <87wlph8r44.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Core Developers Software <coredevelopers@gmail.com>
Cc: alsa-devel@alsa-project.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add quirk for Infinix ZERO BOOK 13
 (0x2782:0x1802)
In-Reply-To: 
 <CAGY5eurPhtDVqWT4DOdu2NotqFQ=AjDidmOL1ixLYokPBp435Q@mail.gmail.com>
References: 
 <CAGY5eurPhtDVqWT4DOdu2NotqFQ=AjDidmOL1ixLYokPBp435Q@mail.gmail.com>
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
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_TWO(0.00)[2];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
Message-ID-Hash: UFFHAV42SSYFPT74BY5ZKFZ7ZQPASBX4
X-Message-ID-Hash: UFFHAV42SSYFPT74BY5ZKFZ7ZQPASBX4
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UFFHAV42SSYFPT74BY5ZKFZ7ZQPASBX4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Wed, 09 Dec 2026 23:05:57 +0100,
Core Developers Software wrote:
> 
> The Infinix Zero Book 13 (ZL13 / ZL513) with PCI subsystem ID 0x2782:0x1802
> uses a Realtek ALC269VC codec paired with a quad-speaker setup. Without
> board-specific coefficient initialization and secondary speaker pin (0x1b)
> enablement, the internal speaker amplifier remains silent.
> 
> Add a PCI quirk for 0x2782:0x1802 that sets the required ALC269VC
> coefficients extracted from the working Windows configuration and
> configures pins 0x14 and 0x1b as internal speakers.
> 
> Signed-off-by: Girish Garg <coredevelopers@gmail.com>

Please try to put From: tag to match with your Signed-off-by tag.
Also, the patch looks still inapplicable, as the lines are broken
unexpectedly.  Please fix your mailer setup.  At best, use
git-send-email.

Last but not least, submit rather to linux-sound@vger.kernel.org,
instead.  It's the right place for kernel patch submission.


thanks,

Takashi

> ---
>  sound/hda/codecs/realtek/alc269.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
> 
> diff --git a/sound/hda/codecs/realtek/alc269.c
> b/sound/hda/codecs/realtek/alc269.c
> index 000000000000..111111111111 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -7250,6 +7250,40 @@ static void
> alc269_fixup_infinix_zero_book_13(struct hda_codec *codec,
>         }
>  }
> 
> +static void alc269_fixup_infinix_zero_book_13_1802(struct hda_codec *codec,
> +                                                  const struct hda_fixup *fix,
> +                                                  int action)
> +{
> +       static const struct coef_fw coefs[] = {
> +               { 0x03, 0x8000 },
> +               { 0x10, 0xccbb },
> +               { 0x13, 0x0053 },
> +               { 0x1a, 0xc120 },
> +               { 0x23, 0x0021 },
> +               { }
> +       };
> +       static const struct hda_pintbl pincfgs[] = {
> +               { 0x14, 0x90170151 },
> +               { 0x1b, 0x90170152 },
> +               { }
> +       };
> +
> +       switch (action) {
> +       case HDA_FIXUP_ACT_PRE_PROBE:
> +               snd_hda_apply_pincfgs(codec, pincfgs);
> +               break;
> +       case HDA_FIXUP_ACT_INIT:
> +               alc_process_coef_fw(codec, coefs);
> +               snd_hda_codec_write(codec, 0x1b, 0,
> AC_VERB_SET_PIN_WIDGET_CONTROL, PIN_OUT);
> +               snd_hda_codec_write(codec, 0x1b, 0,
> AC_VERB_SET_EAPD_BTLENABLE, 0x02);
> +               break;
> +       }
> +}
> +
>  enum {
>         ALC269VB_FIXUP_INFINIX_ZERO_BOOK_13,
> +       ALC269VC_FIXUP_INFINIX_ZERO_BOOK_13_1802,
>  };
> 
>  static const struct hda_fixup alc269_fixups[] = {
> +       [ALC269VC_FIXUP_INFINIX_ZERO_BOOK_13_1802] = {
> +               .type = HDA_FIXUP_FUNC,
> +               .v.func = alc269_fixup_infinix_zero_book_13_1802,
> +       },
>  };
> 
>  static const struct hda_quirk alc269_fixup_tbl[] = {
>         SND_PCI_QUIRK(0x2782, 0x0228, "Infinix ZERO BOOK 13",
> ALC269VB_FIXUP_INFINIX_ZERO_BOOK_13),
> +       SND_PCI_QUIRK(0x2782, 0x1802, "Infinix ZERO BOOK 13",
> ALC269VC_FIXUP_INFINIX_ZERO_BOOK_13_1802),
>  };
