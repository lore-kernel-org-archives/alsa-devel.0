Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4616C606A330
	for <alsa-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QxQUxSfN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR8u7YGM
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 785A06021F;
	Tue,  1 Dec 2026 13:04:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 785A06021F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796126696;
	bh=IuANi8FLfEz8yzprr7AYyhdvMdxpeByQoyjxPtPujW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=QxQUxSfNHAMPTUXotWl+5XrSyqKHaNbKZQy5Semm1NR/Vz4LjMUNf+nC776v9og0Q
	 POCo2ztoCv6xaYiZj2O8LPpKbRQ4JHkc79HOi5bQ8ACrTjNLDlahX8X7jQT9sIB+AZ
	 6SJ+R7nT8PPTVvddDYetAbsOSEJ4gts0eOeLrBfI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 02378F805FD; Tue,  1 Dec 2026 13:04:20 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BBAB1F800D2;
	Tue,  1 Dec 2026 13:04:20 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D555AF80537; Tue,  1 Dec 2026 13:04:13 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796126652;
	b=lkZ3gFuT7k0yNJreXfe5q5ozc8fgSa2v5ruHRXbQcYTuXpTsdWiMsszWcREDEY+CiGIn
	 beP8PlVWVA95CZFJTXBq1MQO18MI3gpnYeXxvFT8Wp3+8rT1wJnCB2vVllEB08NdFQ5Z7
	 F0bxf7mnfd0rT9suUxMA2/p25g1b1NORChEh6L7/gXz3ZlceXIv5vKwjhyNbH/LEyL5PN
	 s4GhekCDnlTkuUCWIuYBSVzW3YiaDMGoVmEoHqd3U2OdvcyICTbHDG85qoEnQ6UYkD+uQ
	 tWXNskKzerY7CefAS6k7VZLgo9F0mh05Jn+hSraP5jD0l7ZzB1vsZKWT41GEoSefR0g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796126652;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=IuANi8FLfEz8yzprr7AYyhdvMdxpeByQoyjxPtPujW8=;
	b=GXDII8WHy+jWRWE0LTO55YdxtPcp8SH7Y5UH1rF3XNW7LAQuAmP0wUfIU5oYYvvWwXHV
	 h4QAT7q3b0YEHpF++EaulWEe6nPktVLzP9auRj0WvnYYizyMCjGB+nowG8fleYMNnty0M
	 qAbu/PL+WHHZXp7d3jWXQsj3HghAliOBdiyAaCKal/82Ssix7+QGaAphp5i7MWY14FCH5
	 ObDR1RdQaEf3I7bWUzLQepnekreyeGjCDGjiofOUb7KEmMR0ijerk2XUSAPdRMtALWp2/
	 SUhlwMGbxo4l/Nj8LyAHRKzY/mBeI3UBD/KMkQ3T9+/uvpkVNK8HwkZiaAyCK4LYtaA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lR8u7YGM;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A2523F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:04:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A2523F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lR8u7YGM
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E94BD60E41;
	Tue,  1 Dec 2026 12:04:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F39B1F008A0;
	Tue,  1 Dec 2026 12:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126648;
	bh=IuANi8FLfEz8yzprr7AYyhdvMdxpeByQoyjxPtPujW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lR8u7YGM6BJIf/9lS8Tqx54/mOX1Ag22xBIKWE2VatEbUcCZCMc+WLMfV1fBACTGf
	 L08f4dXUBHH1gTQrpybYmrA6B7Zy/ehJ9Gbsmee5rBDGqWMZNqu7iZClUtjwXC9SAn
	 NRd9qL/DlujvgOKu/CBkFq3Z0CUA2Bj5vKLe4ZFLyS4X7Bn8e0cUbezg1jD7MAhaFN
	 6GeLAskSnOLTaoFT24eG5+9xgKpMCSi3son/n1x0AmD/Q3aRx4353MFslbWfKKthXv
	 V9Et4VmfLbOGD74SmL8WldMciJs/PXXc7hszG2SY8kEX3AcVmfnQXEkwKRbOUaSZ3C
	 DKhhh3VBlJr4A==
Date: Tue, 1 Dec 2026 12:04:02 +0000
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
	Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker
 protection for WSA88xx
Message-ID: <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="uFboa8meHBaBrWoj"
Content-Disposition: inline
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Cookie: Teutonic:
Message-ID-Hash: ZKN4ZA7PNQRMQAQHSPWY4XGRI5UJP4QM
X-Message-ID-Hash: ZKN4ZA7PNQRMQAQHSPWY4XGRI5UJP4QM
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZKN4ZA7PNQRMQAQHSPWY4XGRI5UJP4QM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


--uFboa8meHBaBrWoj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 09:22:34PM +0000, Srinivas Kandagatla wrote:
> This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
> Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
> Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).

This doesn't apply against current code, please check and resend.

--uFboa8meHBaBrWoj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsOt7IACgkQJNaLcl1U
h9Dy6gf/a4C7hn2xGdRBFjE3gOAhYKsRefKtp4UzHzD3j/P2b3Zwik6AKZAJInRk
9E1ur0DjVv8JsINcZ59x7DOHGmygvxSGRqaijgfoQ5K+/ppZaBRx0cBQux3Xw+4O
CQGBoMEKnA6W5ZRhvDvYKnmxbp6PqcOoRWYgeVN6PYjWOJZ1O/GR4szrMMhKUae2
JXJeqzOAthFTPYrpFomD4V3+IcWWEpFSILbYsiT1T+EGkle0LsUBP2cua61RnKGX
8bmYASXM6tESPPiDe0nqqQ3PsfVC0QYGDdZhyaHZGQGXWwQgWwXIfdpfBlE//MyN
swrFCfN5FpiLHkWfqCr9tPoFJ05+YA==
=QcVg
-----END PGP SIGNATURE-----

--uFboa8meHBaBrWoj--
