Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A505B606A32F
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 17:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QkhV6FeY;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vZRFRJPH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tpHMpm6v25YuUgmnHd9FzMhQQKHA178ROitYVBwFrUQ=; b=QkhV6FeYmQeCKSUTIkMP5PzFkj
	dUN8zJkQhikObaiuV/bKmp02O56jAezt8EJIEL/QKQT0L9hJJkJ2foXGT+K7BEp/W3LLayjC3cBfd
	XKcEGxuowg/qElU8IQCF4K75oeltEMSwncKAW0hHMmK0tl0mEkj8C9WqwMQw5GFeyh5uI2eW3jZRs
	Ra8Pxg6sFgxLCm8WUM645B71eKw6EcCfryG8o3nxWpCwiMoOhoWIa8msNb6Md2ujiXYy6YKffMTLH
	PysSBBLNqM2tOxQj1IP6XoRy2omNLjNEk4322jritXxDCyqJL2m2msucX4N/Wm5fJD5Nt/reaEypw
	3UxbdrfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyKu-00000005BwX-2YPt;
	Sat, 19 Dec 2026 17:35:12 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyKr-00000005Bw9-3MZe
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 17:35:11 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso25497015e9.0
        for <kexec@lists.infradead.org>; Sat, 19 Dec 2026 09:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797701707; x=1798306507; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tpHMpm6v25YuUgmnHd9FzMhQQKHA178ROitYVBwFrUQ=;
        b=vZRFRJPHBe8N8Dar7hpkjfrOv33J76SD9Z/eoQ+0Ov3yBzaUREfZnPS6vau9fP/AKf
         AF22jaa4Vx/Fj4JPYI+W7nE63eK4JvPHDJ7cGSXeSnCRCoT/dg4YfuML9sg+mDrWhykg
         S3nBQwnFr3PAN0nYGQ9Kg11of2OCyU6wXFMxw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701707; x=1798306507;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpHMpm6v25YuUgmnHd9FzMhQQKHA178ROitYVBwFrUQ=;
        b=O/vuylRJH7SvFq8N+5wImOEKzR5xDq4E7ndqKDy8u885rxaZQJwqEH8hxFqq2dlDgC
         1Pr0qqu7S2keHLh975ez8/8ZRzHfSXEZSteFb9Kh8twu5iOLT1SCcJAtWukLpiI0wzIS
         t9R0nBQuDqbNeSfFnlig5LtvvPjOLjry49xyp1kLv6hu/Z8cdkKYPt6xLI4Wc2+apYg8
         EeJMZ0gwxEmxyAVfG3OFRNMq+8DGnwy5r/aDqj17Rm/lE/cGhBRnyo9rXDxHHLD+tayj
         DfVW72IVt3ku+7Pi8UKDk5y2SYT8LiErfsuBDyL+FAccXDK47iECoNEDrwfxEl9XPwym
         3eZw==
X-Forwarded-Encrypted: i=1; AL+hErFidbsHf9+sYoL5/hDktV3IzeAZe0QOoCA0vYaIgPasV+wa2SH+oAX3ZV3hE1iqUpf5xlg7Ng==@lists.infradead.org
X-Gm-Message-State: AB4q+uEIZsuwuFN9fW2FFmvQRPvu3Q7ESK/jWt8hKJVfifmVmB5UWWGq
	BW+atjEWcSEQDtQhMYzoNWuo97+EL8fwm5Sn+O4KFaN82Jcz//vVz9ixy1+aeW3doVE=
X-Gm-Gg: AZFdTZeVSY6+z0NJgyuA4ZWRvjtDcR+ZMERi6sLCQl8C1Jb42ctijjr3TLVwnwcpg5M
	naUurzvyjFUX9h4L17q3tDPgWGnnbjmHgNMExDRDaZ+cq3GZAfZYsg39222kxWqJsbJRlRZxyUD
	xPVrgeX6q1JoT7C43eujffyhi9Tv8JKkNAEE0E2piluSrfvJIQkHbSc0hWrq4r2bWdJW5gi6x3k
	zqdm3ELr9DFfxcM3HN4MH/vEmuOgk+wgk1Q6f/or5S1xkuCcBatkR9mAv6u8H67n9axOrs8jyMv
	DZsmvnJmOYk4A2KZv/u1XRfmkGEvvI9j4qzhGzJElWRmkz5iRm1Ls+2Bn0GcZxWlgaRK4XXCR6Y
	A9l0WSMB9AJch7qFwGbs18qzFpk5KI3+Xk3TOhYIKezIZnDmneBomnFs0ZLJzVm6yf57F0yzKAM
	4q48HWNdN+uU8pY/jIUUHAILzMOp+Ick6wd2GxGzUsQXywjqlEA2hpqOC9d1V3KEHNap4tlBD2q
	HefefeR6/n9QfkU2p45zELNGXhU7gOYpq7jhRSi+UcvVSGAb7/FZbsoZQbynPOqyBpAA0EJ5nQP
	7yQJlYKESpsPXVybqhp+C9u/yVy5F8PSrtn4Rfzs3HOVCKCZOmrfSxo0gIdJt1WIwi4WYYw6QZ4
	ipOZvuEOTaStLdCHQzZfsazdS5VHNQ4faLMIA8iWQlKinlJXOgoxUoa+Xny3LfsnSviO4uIu/XC
	JWkLMPnV6yqJfwKJRMhaFVofTSPYV+4FsAJipCvj9Wkd6kJbbdQTYg3GURAeDX9cgWUXuVcvZrZ
	NJCLbP6B8Fkqs8GQ6C5kWZHToNq9YB1Fvqu
X-Received: by 2002:a05:600c:6285:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bdb256f7e8mr40763285e9.31.1797701707189;
        Sat, 19 Dec 2026 09:35:07 -0800 (PST)
Received: from localhost (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccef4asm5319376f8f.47.2026.12.19.09.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:35:06 -0800 (PST)
Date: Sat, 19 Dec 2026 17:34:55 +0000
From: Chris Down <chris@chrisdown.name>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, David Matlack <dmatlack@google.com>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] liveupdate: Serialize the number of files using an FLB
In-Reply-To: <ayL8OcNuyCXTCpuB@google.com>
References: <20261216010411.1220204-1-skhawaja@google.com>
 <ayLgasbsQEZZdj1P@chrisdown.name> <ayL8OcNuyCXTCpuB@google.com>
Message-ID: <aybAP7hKLGkdgJ_N@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_093510_184172_F0015268 
X-CRM114-Status: GOOD (  12.09  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Samiullah,

Samiullah Khawaja writes:
>I think that patch is moving the FLB serialization early out of reboot
>so it can be done in early freeze, so intent is maybe different. Also I
>looked at the code and it seems it is still using the shared count, so
>that might not fix it.

Intent is different for sure, but it still fixes it so there probably
should be some coordination :-)

I don't think it still uses the shared count as far as I can see.
luo_flb_serialize_one() adds one to ser[].count for each file as its
session is serialised, and luo_flb_file_serialize() only reads the refcount
to warn if it's zero. So an extra liveupdate_flb_get_outgoing() reference
never reaches the next kernel. I also ran the same test with Pasha's v6
applied and .finish() runs for the FLB with the reference held.

