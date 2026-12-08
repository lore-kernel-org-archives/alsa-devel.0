Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01913606A31D
	for <alsa-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=EaH2vY3a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cELagRU9
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 78E2B601D9;
	Tue,  8 Dec 2026 12:34:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 78E2B601D9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796729707;
	bh=IxNozRUXwv1Wwap3nHllFG0N0RuiBjafA08SfB2l1NA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=EaH2vY3aNYfrxxDPNsRHn769/WLYaAyV6ssw/KUtOrCxZtACbpofAhnxbWhSyylMH
	 0M4N8meZb7UJAvG7l9P0V4VnDfdX13KZd93AU7uptEPQVPHmLzK+tIjwjKUqJhrrDo
	 t3H8zm95js6Og5PURv72vuWiHsyfsN9MlHvyVMuI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DEB0CF805EF; Tue,  8 Dec 2026 12:34:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5A508F805FF;
	Tue,  8 Dec 2026 12:34:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5E193F80538; Tue,  8 Dec 2026 12:34:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796729660;
	b=iW6wbi5LGRNExtRTalzYTW4RZ2ZkhaaQMhW3dieh9RebLvRs2AAIeZimD11rrqcrOofx
	 9Y4ReDdxEke7TvOgjsIsKhR5uYhLo77mx3WBaSFXbCImEC//ICbvUYezNjJKFqdtIE2rC
	 spEAbZI+gogZ9n3O+ybwd7fiCpjLay2eAmzFdEbdFGijtmf9mdXMFhSPWmABsVE5SlH6N
	 encXcxFK7092vtY+VaC5VuiqlQCgRuXUCBj01WBF89eBzVbYn39d7TyYxG8DAW1AIrT6Q
	 Ee/HLHOUBUJES452VZt+K6LV2WG6bucNpc7tZM71F5Pdcfwb8h7GuxjDmfZuh2Fpr4A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796729660;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=IxNozRUXwv1Wwap3nHllFG0N0RuiBjafA08SfB2l1NA=;
	b=mwx2TxCHfMgLYM05xWqGmcj5wq3OxA7iNnHemiDtIiMW5fLGRMmgiqbz/hFkrt3ge3ZU
	 vbJmWme39VIU9PC4Akug5j/fmJ2iqZUvSNJ5hkgs8DJxTv95qQ2UkMcQBGTxUyVZiwj96
	 zUPfztvrTknXK9gPI0/Pe8A/HZ/bBecMdodJ0bju9f/cqWu6SHdNzT+pbNKcyuxiW7ICh
	 pUYw4Z6/Pkp/kVaXF2ZD3wQJ7f1tWIPeHp7UnsvwHAGs4NLnYOa6o232xafYBRaPG5g8m
	 Fr2UYRUzfm2uCE1I3DtSM8LcFv3jjNvU73SH4kiXbT18U959+45g583ni0HLOvS3nAA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cELagRU9;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5D3DAF80095
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 12:34:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5D3DAF80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cELagRU9
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 920B8609E6;
	Tue,  8 Dec 2026 11:34:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DDC1F0092B;
	Tue,  8 Dec 2026 11:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729656;
	bh=wOMwApWdTgenUKop6Utj3/4CrZwMhmsnee9CijS9TIg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cELagRU9XECqtIwtHvQ7BxU3s+brf4caa4h1vfHJPu5sg39Rq7gpW4vTrFrSrHgiG
	 wW0hG3EweeBknzkSg6j6uSam7ECRlGpBXqwfDlRKWdbnNHeMtpC8CnToG7przAMUNr
	 NzjDKCXhPlFxKav7dp+12ILMmbHz7i0drbPoffQuUuP6Egf1diJ91sT2BQm0l+vaP7
	 v48FqG9My2wpDNcjqfwZD7KP9LGB6HoozGIrfcoWucf+IBGAawkASitbpb7eUDncMj
	 r4gmwShrpiqSVhbh8OeBBejwlL8hJd6Y5Tuw44zL3hfpDPGBnqKdQ2tm1iJT+Ac5wX
	 4O4onw7lvuCOg==
Date: Tue, 8 Dec 2026 11:34:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Qianghua Wang <qianghua.wang@senarytech.com>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>
Subject: Re: [PATCH v4 0/1] ASoC: factor Senary SDCA helpers out of sn624x
 (step 1)
Message-ID: <dd19f078-aa28-44a4-85c9-2c3e4e8d5df5@sirena.org.uk>
References: <20261208092132.764704-1-qianghua.wang@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="uoWYpbCKafovikWf"
Content-Disposition: inline
In-Reply-To: <20261208092132.764704-1-qianghua.wang@senarytech.com>
X-Cookie: Vax Vobiscum
Message-ID-Hash: WMBPSXJ5FINUQEQEHQFJ27SSSUJZKC3Y
X-Message-ID-Hash: WMBPSXJ5FINUQEQEHQFJ27SSSUJZKC3Y
X-MailFrom: broonie@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WMBPSXJ5FINUQEQEHQFJ27SSSUJZKC3Y/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--uoWYpbCKafovikWf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 05:21:31PM +0800, Qianghua Wang wrote:
> v4 respin per Mark Brown and Pierre-Louis Bossart: factor shared code out
> of the in-tree SN624x driver first, then add SN622x in a follow-up series.

Please don't send cover letters for single patches, if there is anything
that needs saying put it in the changelog of the patch or after the ---
if it's administrative stuff.  This reduces mail volume and ensures that=20
any important information is recorded in the changelog rather than being
lost.=20

--uoWYpbCKafovikWf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsX6zIACgkQJNaLcl1U
h9AAvgf/flOU7Xz+9II4ECofdP6cBvc0HbvBJ2GgasTtg6jQwdb/JCkMT0HDg02/
jPM+NMua+PKygtnjFp8Mhq4iqWN+j72D1WvqNlVHF+aHwewPKe0q1thR8p2x6/LW
5vt5jnAVYJMECvPFbvhJhOGf0lLI3/zWIANF5F5U/7CW+N3wTSbnW+6DWHnDNvd+
zzi4DEV67bVcf7Z6/pABpjw1a6qKsd5SICp8l55zE1m+RF/hjFoUPbkUIApuqEpR
+fIFPTjCy96UWiHhD5HuJMRTrKheCC1Tq+f/YDjpQFjTXMppocjaVUH7n4LFgySK
rENT2AEaY28woKdriHpLAv2j4w3lNA==
=LEJ9
-----END PGP SIGNATURE-----

--uoWYpbCKafovikWf--
