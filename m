Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526FD606A6A9
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 02:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nylOfxRX;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tGwDuzpi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=; b=nylOfxRXFkmWd0TlrAPSlIfxUF
	xjanNCdxv6thYof+ZwtOHzxy0z+EMzKVs+nOq1HXV3lSRKPtXIfyiz0++uu2TN7cVRAISXcCQEwA6
	OiPyhqpxCRLv7fV714+I6ULH/8kbivsAo316TlftTjhVOsg4MpSMULs96nU4+PjxMwnpLqIBlSbXV
	8/RVYNZWdur+qk5ePIOqRFFd7+iZm18aT51tNHQR/+AhVLQlfHxgx076fIG07hY2a/dhJzj7IQtpc
	U7Q2kKVYsqQda0X7Wgqo5XNdhq9nvMMlwxnL8171hK2MIDWcTqKKY3kwdt5LcusDshAxKnXKaEBZ+
	+zqW6Rzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvR-0000000Di2c-3sJ9;
	Thu, 10 Dec 2026 02:30:29 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvM-0000000Dhxy-40Mj
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 02:30:26 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b5f67966adso1271207b3.3
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 18:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869823; x=1797474623; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=;
        b=tGwDuzpikd7w+h8vsvZcxoFxFTpbr/qKl++vGU/YgIv7pEq5RxiWbG3A6d4ZAdmnD6
         jFUvRpT8Cn4CDCLObb8quzVZFMfPmsZ88h00oBJ2NZDA1ptlVba6vrxf5MdPcipIQ5JZ
         e0sUwcmT3pQBxPQGOyFHOmc50u9pFLVXNYqU8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869823; x=1797474623;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=;
        b=hXPMKnPyjGtl6c0sawpm6t+tJaxFy7/g008LT4N1ZATxjL5w7Qq00ZNrsu+u/t8bLO
         nI94M3RTxOLaWWMt+SS3KY+GJwfHc1q0Env+tk42DFt5NApglmnXHIB2GMm4+LgiBPto
         qf0VAwYMTbjnVkhCzESLvYD1PJCNyX1werfCmoLTmHkeRGG0RY601bEmMzSSLXgWEcSd
         RaFZAVHj8F2+4CC6jsyIW/MKm73t/7bZhkD9iZ4/8RA3PRkvArnirg4vaXpvRPxUWEuj
         ge8JcNpL02t/rQs9CZhHiqObsKEPMGIspAQaNetfiE84mSb09OaNsNum0RXdS6zrNXxe
         X90g==
X-Forwarded-Encrypted: i=1; AL+hErHHRB+y7bZfA3AvtUO0OrzfzAzOOxFDQWaQRWtkFr9w/40hdlJOF1Z6uxTK6hJsTYFNzKREgQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Tm5DuKKMgCS2At887QRZrco8nKQGqpS3C/NBL8vTQtZ2jBii4
	UF4USD/n1uVRYcDMKVTkHT2wpmHpPF/iiPurMNo/9fWjR66pd54p0Suz63lMW1GBfJs=
X-Gm-Gg: AZFdTZeWp1V7rbFPk2M2aRjvRasOsG1GXilO9dUpPIgmQh+JSX2z68Dt+vgyaxBdqxH
	dzkcrip3QZapwDqCoJkDX48vIsSC/r8OpRej5xS2ZWmnwxNnistMjh6LXvdxFIjtafDxjx4WAn0
	yUGTzg8K+KnqsiEBbzTxpm4/KLpp7CqGwB8qFJ+Q0NuqVUORtZx3aQn2EJnmVI15HJT0IGVgSqt
	eeftAYSkxvRedlnLi7J8PBsL7Xl728yoF8XpoEUizPdr8xplAnv4Rp0rcqjpn6rsoG5+mX9DxKZ
	DmixviD6vAQ7ebmc9b9S4WEvw+U7fELK0xeJ2At3qi59XYucakhd9xRmyFF9zOjcrv1+B2IpYcm
	N7daIuRJiVV0vSrdvCjKzKtaBFwWwxYF+Ktl40FvZ9EdNgQxdkTsNdRCQvEE/7tGdcBj1uwjjU4
	riXvC4vVB/1pRMfmhuthIse2U9xRuzNWXKdSSJgyeU6Eic9gmtMZYgqd1c4nn1+7GKN/w1ug5Dz
	0i5ZI/xkdD1mbrL8cIWpHLRCFyRN9T9yYkWoCpKeQYFYYmyX04HG7s73rHl+e7qYogGESEFJWlU
	uoYadBfOo98K9ICtlb+tvxM4dfnp5Mf/prCVsIaArCxBj0uEw2TitC2iOEA3Jwq8DPTGlGoNL8c
	UsInDuGpgU470xsdwWAgE3Q12naGEtEJRUtrvAJU3TPCaxYgpg2hvZg7U12oXXFMebvVRsW0XI4
	w1nnzraB6EBq4zRYzePqZnvvho9tfY5ITP9oHFJtfKQeIK77STwHmrYbuZjbZJHc/mNlD4mkh5Z
	MIrBHAnyR3e0vvsifwS
X-Received: by 2002:a05:690c:5:b0:8b3:416:b1ae with SMTP id 00721157ae682-8b735aa522fmr24156457b3.16.1796869823410;
        Wed, 09 Dec 2026 18:30:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm18635797b3.16.2026.12.09.18.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:22 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:20 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
In-Reply-To: <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
Message-ID: <axoOvAk5RNbx4Qly@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183025_052082_2353ECA0 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Mukesh Pilaniya writes:
>+	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
> 	isize = get_unaligned_le32(payload + payload_len - 4);

This is wrong for zstd because the size is only in the frame header:

    kexec_file(zboot): Implausible decompressed size 3460855772

>+	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
>+		return -EINVAL;
>+	in_len -= ZBOOT_ZSTD_SIZE_LEN;

For the same reason, this cuts the end off the frame. You can probably use
zstd_get_frame_header() and fall back to the le32 at payload + payload_len
for older images.

Thanks,

Chris

