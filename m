Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BE0606A322
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 08:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kczLMxnK;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=OVizSqKe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=; b=kczLMxnKwLAbi6gzDynPtmBfmu
	QbS5XhjASTxBeG9Czgi6AKfW1P9ntincYJXGrWeGJHBVWcXZMhKWer1fu6oHOHRs2knrXyJKeXNVx
	kuM5TkydW0DFay6kciXQWjZNWfiPrq3VGFxic7z145McuY5HH6Y6Ggh2eZwrjBisL8AV+WKR4fbDD
	irC9M5DM558c5bdLxpThnaTHX1aEn/OMd1gintX6ISBaAWAX3dI5V9CleGJYVf5cOpx80s5/DMjtB
	Oiy9H+xPVLHFQB6n3mKv3mc1R8o8UwPMipI/9JyTp8biG8qCHxbAFAlYQhw1TwtAKGNK5CazmpeYY
	eycmsYtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1mq-0000000DnXf-2IWA;
	Thu, 03 Dec 2026 08:03:28 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1mn-0000000DnXI-3rlC
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 08:03:27 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-49412eb1474so9382097f8f.3
        for <kexec@lists.infradead.org>; Thu, 03 Dec 2026 00:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796285004; x=1796889804; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
        b=OVizSqKeYKJHEEhLd2ibl8QkdN+FjQIrqLrhnfBO3vhqnxxlqgPLVcWzwX8Ep5OWSt
         vR6BpYuA2kIk9cEfK1cNz1kruiMmDwg/URh0z5PadZLKttTQyjbY2mw+xZkBEuSkonM6
         XAkRNvXSkLw/1fXKP+OK17pk5epHspkHmVf1cggQBfemBcJFv9yl+bIOgSm8N6IypGlC
         xPWg78va6n22IeEfDpXfsJq5QOTMhGu36CbJqlpFQbDqlpumFusKUeqJhPOMLqUPehRR
         j3z5SPlDBCGXLfaSmA3F4wmdK9+hiaIG2cErA8rm1fo6A2jitFyMS5+BYDMPb07xvhPe
         uKaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285004; x=1796889804;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
        b=MpcaBrKcAmf1KuuYujEtaAmbVoFsWsDbnpjHAMwRB2SswLgy8qJKXpQnXU8NI6gN+4
         p5l6i1ce6sKScvk4NgE3rgN6nojQzBwLQUVv12616ib7H6FLJCQ4G8NGT4uLE37t2ViX
         qnw0LRT6fxxGPvvj5rNSU45l4EesEpocdRmn1cWteFR0fUCQGAJobaMb+QwtfKBKdW1w
         4lYQp5QINfBiY4daXwDb4j4BFilN7HeuvlxyUZcaE190ccKlvM0UpYhyuxF7MGg9aU1e
         Kz+bVFfLb7PR1YW3ABLYZU8C/uhyu9UgeSmN4unfdzPkE5azAUT+Ex9XJn7/VjZDkQRq
         hzuw==
X-Forwarded-Encrypted: i=1; AL+hErGarjXZUR6N0z9FGMd8LPV81DR50GruARDrVKI4rvxcMn6Kob7l9BmowUx1hIs4HvE3HcjsxQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8a5S2FA4UBrpoRqvXj34UsO31gtrjwzF9sLHOMSK/LJKN5JJHw
	xQp/TI64VbAcWiSdVUcx5Y1ffrbQ2kECmDlBjLDJjBlx5t3KgOD+Anz0PxdgV08Ajxc=
X-Gm-Gg: AZFdTZfzKHsRabkI7ZQPPPERwZ3TAH9Qji6g88OAMGfMHttpeeCOLy3aHWIU+4q0lY4
	9RuLVBWr6cPVIngtJsGRabRXAcdOr3wHiUwLCHUaCzRZh7LVZsxLjKbvHsZVr5FjsJNISbDemLa
	NhYwR3rcik0Srs5s8F8Q8zTt+eVwv3LsRTfs2p5xh6WktZAdsBx+L7BN0C5Ngwl+Uk4gbDf6LrQ
	fTCz/EP3Jb8+gP1uvB166UbjbhK49Yqz2ooifDTz94n6UnCAUjZYXWxMqd5WhIbIwM8+Q/M3qFD
	UaJ/4ltoBV9CM1fqmmAw/vPrKYVl+jkHKO2I9edUy1H08joASryLTi0+bk9taxtXWWNHEiTlIbN
	UX8Tey3Znw5lIQfD+75BUb+RuckmlwoyN/OJ4cPghOFWMx1J2Jm7kscrRosrFOKSqq7hNeVeKuu
	1snzH5fWxy3XjP3U0ojZFMF3TZIkoLI4veOTjl/bhK6Hhu3uoSV+LGqYG846e5f7EaUBV4E5uLT
	lq2sfpWINBllHEKsxHSbqeHuoZxAPgvPYmc2pbqz5C2W+vdpkS4w8EwTgY0iOMnJJCqkFu/a2MW
	FnTx1hsj/2o5xfaVxg==
X-Received: by 2002:a05:6000:2283:b0:4af:e519:cccc with SMTP id ffacd0b85a97d-4b546663d5bmr64578812f8f.12.1796285003895;
        Thu, 03 Dec 2026 00:03:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm78904620f8f.56.2026.12.03.00.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:03:23 -0800 (PST)
Date: Thu, 3 Dec 2026 11:03:19 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fabrice Derepas <fabrice.derepas@canonical.com>
Cc: Ignat Korchagin <ignat@linux.win>, David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>, keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: asymmetric_keys - bound PE section ranges in
 pefile_parse_binary
Message-ID: <axEiRyMvpdd9fN9Z@stanley.mountain>
References: <CAOs+rJW1QymCXkr8-mU4kwMFvznnC98CXVvZMRjqpXwjJutdtA@mail.gmail.com>
 <20260815114533.2171445-1-fabrice.derepas@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260815114533.2171445-1-fabrice.derepas@canonical.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_000325_982495_939AD70A 
X-CRM114-Status: GOOD (  14.21  )
X-Spam-Score: -1.8 (-)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Aug 15, 2026 at 01:45:30PM +0200, Fabrice Derepas wrote:
> Since we are now centralising section-table sanity in pefile_parse_binary(),
> the natural fix is to reject n_sections == 0 there as well, e.g. by folding
> it into the existing bound:
> 
> 	if (ctx->n_sections == 0 ||
> 	    ctx->n_sections > (ctx->header_size - cursor) / sizeof(*sec))
> 		return -ELIBBAD;
> 
> A PE with zero sections is malformed (a signed kernel/EFI image always has
> at least one), so rejecting it at parse is safe and closes the
> ZERO_SIZE_PTR write too. I will include that in v3 and cover it in the KUnit
> case.
> 
> Do you prefer it folded into this patch, or kept as a separate fix for the
> canon[0] write? Either way I will respin as v3 with the KUnit case once you
> let me know.
> 

It's been a few months...  What's the status on this?

regards,
dan carpenter

