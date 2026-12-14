Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C8E606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xi5/ssHx;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jvJNcGQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=30JinCLieouA6yxCSPNi1OG4qUGBEw2dV4YiyFggCOo=; b=Xi5/ssHxrdrFKQgluyKTFYw288
	N//0zh9TbP9YzIeCxWKFU6yDsffZraptcdXp1MRmWLldGy7UyCrQDlSr8AlSUCfQv3nz0fJVVgHvz
	Us6Cg5fd29F+ezMQGnsNAkn16CS33DXG7E76pv5QJWGsxQtKvdMC22k/Uk4xlWEdnhQ0W85AeL+MZ
	FREKZ3M6zLzogAh6QMQVC4ZSC72qTyLBXGd0JMTe9Ug+KWehc+RoQ6w1jEepBofhhZyYMIDSUHgsE
	pvqIPhspzKHD1zIU8JSioBfQ5x7mFpJBlazyyP+fO9yW9H4aTet25McMdWogeri3XXTC7wgukCBPt
	o4yeLtqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1sQ-00000006mGF-1DjO;
	Mon, 14 Dec 2026 08:57:46 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1sN-00000006mFU-18ji
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:57:44 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-491846221ffso2086683f8f.3
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 00:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797238661; x=1797843461; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=30JinCLieouA6yxCSPNi1OG4qUGBEw2dV4YiyFggCOo=;
        b=jvJNcGQR5gbxAnEk5K/LLK56V0XOr6tcOYV3/OTAJ7NcJomswFABoXSFRJ6t7Sgq22
         Cz5lXDoZ/zUrBZt3kpc6r4pYonCwJOT1i5ZaGTjYHtv/vAQim6tbLkBs74EuyWytcZPA
         H4208hV3hoFKwaNegL8R2ZmOax/jh6j8MqVjQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238661; x=1797843461;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30JinCLieouA6yxCSPNi1OG4qUGBEw2dV4YiyFggCOo=;
        b=Vmp56RbOo2TFz+Ns/Gv+2TGG4t7j91Hb1L4zyGYnJVFUyaMoPYoXI/dcGnUFfe5qYw
         zUJ1VZFDOzvbVKVIP5OJ5aga1UcISrBRHbukuUSraLqQEsGlR94HjQEqQv3UNUNg9n1o
         rKaGGkv6QbW5PDbyhK38xZUH/iOuRZn8brsH5lq7Au5+u5pLjNchbkM5UU+OSsVtvZSH
         QvG0OBFONWO8S617yDld1rhRMHU1tjUZL66aiXiFmjKA8crK7nRss7Q0rpqYUyTklvfU
         YCBJhv3E77AkQt+NDR5Vmr+3rNRRkNvUGfObnnui8GzvBVjF+hZh4atAu0KAJn/vWtC5
         7u8g==
X-Forwarded-Encrypted: i=1; AL+hErGVD6Z9VAEUlK5DGb7CIK67ZsbdM178NEImc+JyFvgY3rAk78n4hxpxw5vhqdy5ijpZwiiRFw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGVKS81RUhBw3yVFDMrv1gVPgmkQcgvyhB7IzQBaMVz9al8rhHm
	9PXPhXx/4kPo9BLA/TIUEnRXi9piwKxP7X2Oep3XqhCJ2jACvV+G2ELP5ggNHBSb0Dw=
X-Gm-Gg: AZFdTZfR+RVSFqbndBfQbuREsRhArmjuOmEtPpuZXj2al1tMirWXmIbKj3UyOsHP1HB
	sFOFtcYcw2/VQzVNHbJHrgSg85wFELQf7F+nwpNyoC1WyniaRjyXyF5WGg8ymR9a8xwtvEyRoI8
	lzkFEbjudVSjS5CkIa13M495EbHH89ocnHz38yKwysZHqhrTnwyrEFabVPWKAa353lS6FSXYlg0
	J/ekvKNynNB7QpTKFO318xS0fksznMcS2nWObJEGcG4j9w5KHvNHO6DJeLj2l/UmpuxNU1MvvGc
	J7zwA9BJRY9w7A4w1QrcrQ1fDmESxWJ/BUo4WI8dxxfFwHS5ezQXmDqt9QyjLrZt4NyEs3cvjwY
	zW7Y3MKtWSLgRTyhpr87SWc8U2vIl+gRwkebqP/FB91xx01E/NpukgX4di+aPxAukADYJUv20B8
	KZBrZyQYMNnr7TXCXoNBAA0LIRdzDoENqLrZ6XTpDmwkAGxTS/HHGuAZ8Iz1moWRIeqQ9GrKk/S
	2B6grRBxMdlcdf/IWkBXnoFzYiRQX827Kxv/w4/Lsbxk0JpSMftPxX2AqWiJSGqOMFMBI/+TUA3
	2ZUCgHbdstIG1F/UBIsKt9sUFLiZBpePeQsfYUQRcY5KRcCYjobkMXBhFeiDNLc+DkA6wAwYBSW
	b88aoTUPOtoQYlF6THoCaQNwUxlcGMJXUJs0j+/zCvCEEzMFI7nH9U6O+KoxqUvl/1CsbgTEpIZ
	Kit2mrcOBBGNn4BYkVVrS/aGbEvu5fqkGkrFXIraowYUBFvHl6BOX/NBkG
X-Received: by 2002:a05:6000:1a86:b0:4e3:462d:d09d with SMTP id ffacd0b85a97d-4e4e23bf72amr10027014f8f.5.1797238661433;
        Mon, 14 Dec 2026 00:57:41 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ca77sm8611046f8f.34.2026.12.14.00.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:57:40 -0800 (PST)
Date: Mon, 14 Dec 2026 08:57:38 +0000
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Dave Young <ruirui.yang@linux.dev>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, vschneid@redhat.com,
 sourabhjain@linux.ibm.com, srikar@linux.ibm.com, kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
In-Reply-To: <ax-tAMAatcXGeiUm@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora> <axt1VfnyAg5a-4x-@chrisdown.name>
 <ax-XMbd-_PapAX4f@fedora> <ax-kTmRfUKAsfytc@chrisdown.name>
 <ax-tAMAatcXGeiUm@fedora>
Message-ID: <ax-vgjIsEAzhIJsL@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_005743_337056_4B54F6B0 
X-CRM114-Status: GOOD (  12.71  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baoquan,

Baoquan He writes:
>I personally do not suggest spending much effort to add code complixity
>because all the on-flight DMA corrupting kernel happened in 2nd kernel,
>usually it was intermittent observed and mostly it corrupted initramfs
>region because it's bigger. We had never met corruption happening in 1st
>kernel during shutting down or jumping. The special handling of virtio
>.shutdown() could cause that failure during shutdown period. If you
>research the virtio device .shutdown() adding and the followup fixing, it
>could be an exceptional one, that's why I said it could be not worth
>solving it.

Agreed that a vmcore from the first kernel can't help with DMA corrupting
the second one. The case I'm after is the first kernel oopsing or hanging
in a driver's shutdown path, and I don't think there's anything there
specific to virtio.

Just as one example I found from spelunking lei, Sourabh's reported [0]
nx842_remove() oopsed under device_shutdown() in kernel_kexec() with kdump
loaded, and the panic went straight to "Rebooting in 10 seconds..".

>And I suddenly noticed you add CC to kernel-team@meta.com when I replied
>to you in last mail, you are probably from Meta. As you know, I have an
>conflict and argument with your colleagues in xswap/vswap thing even
>though we agree to collaborate, who knows. I need to stay out of your
>patch reviwing in case you might think I am against you. You can repost
>with new way anyway, I believe Mike and other maintainers, reviewers can
>have a look. If I like your patch, I will ack. I will mute if if I still
>reserve my opinion.

Oh, please don't worry about that at all :-) I'm not involved in the
xswap/vswap work, and kernel-team@ is just on everything I send (it was
on v1 too).

For what it's worth I have never read your replies as being against me.
You're weighing complexity in code you maintain, which is entirely fair,
and I'd very much like your view on v2, even if you still think it isn't
worth it.

I'll send v2 then.

Thanks,

Chris

[0]: https://lore.kernel.org/r/3c239727-6c46-45c2-80e7-d6853427f72c@linux.ibm.com

