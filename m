Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90FA606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 05:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3lZlEvz9;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WlGnTivS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qdEAMyrDx8IdZf6vNxUf+uccZQdgy5W7pubA70YdPAA=; b=3lZlEvz9kXPcCf
	Bqxge1yvcXa2rhvp/AjsiXghg5X3357ec2UdOyNrMrNd5KTAXQ9JS2TDnDhHZJwQTkm9HTDWclRaD
	7//xlq6EEwXqx1DmiAmjRNVCWBTxe72GdbCLVQY2dF/NGLADAQDKtqQ9k+eCb58bZ89qZ831MS7PD
	xSHuqYEOKSkhB6rqPUagrHdKCB7CbDs4FyvohiGGsinuexE9BAdAg4ZBrNF+TXLxNjr8pjKYtv4mg
	WM9hrZopXyHIS5BJbVwEy9xoxcSO27z7ZRFtgkso/oF7c5uT/r62PjuUuuJYarRUran3YnLqD7n53
	CXSLKhG4iX9TBJm9WZGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe46w-0000000FlEw-2ptk;
	Thu, 17 Dec 2026 05:33:02 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe46t-0000000FlEE-2QkN
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 05:33:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797485577;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qdEAMyrDx8IdZf6vNxUf+uccZQdgy5W7pubA70YdPAA=;
	b=WlGnTivSLQ/J0+onOiUPptzTA3D9cm2hv5LLDB4Ac2dQpBiTr5HUfX4Dja+dUtrtwQZgTV
	p5yarja7qp8BX80PdLlowoD8tLUZDCjeH4Pd70CCDonOLWGyyrOVxlGxR51I17eiMjCUcM
	IkcExZATr1whHQtlfWm9l3zRJ1yK1Ec=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-93-vXQ8EVKsNW-LS4ZzVk958w-1; Thu, 17 Dec 2026 05:32:55 +0000
X-MC-Unique: vXQ8EVKsNW-LS4ZzVk958w-1
X-Mimecast-MFC-AGG-ID: vXQ8EVKsNW-LS4ZzVk958w_1797485574
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso3912825ad.1
        for <kexec@lists.infradead.org>; Wed, 16 Dec 2026 21:32:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485574; x=1798090374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdEAMyrDx8IdZf6vNxUf+uccZQdgy5W7pubA70YdPAA=;
        b=NyHyWKunuF0kNOZPOklUkutmnAdf7CToM9nYKKmbmb5wlmopA0IRmKIkMKgDXMSKUp
         KNh3aPGZ3AVxU3dOi9WKfgeZNWz786GaOD8sp4+yGBR5ceDuHO0JRRj5IeUYFmdADa+f
         Yd2v9UCGVPkckJ1m4VAytQIgdFiMR0kFOpf02POVHUyjMiaOAEdLIpf4AaVYJM1nOii0
         LlqsuQrqTQrGZWHO09gix59lMXPxTK8mf+5sWZ6uDwIWQnWqljTC5mIS3NziQ/qEszB/
         toX+PRqdbB9vFeyugeimqkD1Y9yQeNyugnjOPaiQHFk6BJM6bW4g0Ok5iLNPtf6WFtkp
         xMmA==
X-Forwarded-Encrypted: i=1; AL+hErG/3NMBRZ6M1rcr80vTCrEPXdPDhya5987NnBmorySxlGHtY1c9bRqxCIeYx1QxNXmUH1gL7w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFcdd8MO/zxI99Z7KPAPKnST4fU50tubrslyw7CrdFO01HT6rFE
	mJhrEvpwthA9OVgz57IkWYoFpks9LqqLc4wwLqvaHRa5dDGnn1drP0EuSK9dcqIj2hjBwwv9/In
	fZJZfw25GhZjd3272tHW2VtmWI7ec3e0RaEx1XYPaJuboGjH7zzB1p5UD/dcmXg==
X-Gm-Gg: AZFdTZdCDAc6x5X5ww1vNn45/WKPfL+TL9T+MdJbBerLdh1Rl9rWe40Yo1aCcbGpI7i
	7QHddOKMHWAVRlVMCrM19eWVwwxfktgYmwSNgn2BtzoNbJMl2uqrSvQNSOdvFPXwaDe5O2K2YsQ
	yX+Q2f4Ip/deWhuaDcduB3mhjPuaQxJMT2CkO/yRAJ9yoZRgtghVxPdvcKt6Ul+9tpGYwKbs6uM
	eS5hTH9655SMdleGwinvKmkYtB/DTfhX3sCSxP1qkTkSCnwvKiJyUklz64OHmSjMHF1qE9n9nva
	fcS1Fl+2piFrGakWqCXEXXdY1Uktzc9x7d12TdcJRlj/PodnlW70f3KmmXx6WwXAzAuB09TIg06
	6OsNz+jOefo07OUCyKTSQy5Fs5xjA/flcXUBFPyvcxdA0x6kwKiQttXDr9yYmfIpk+xauo9SmWM
	1Sevuspkfaovo38cynJwVegDjzoledqdUjU8EHiHSDWHgUFI4gIOCEmjM=
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr8269695ad.43.1797485574056;
        Wed, 16 Dec 2026 21:32:54 -0800 (PST)
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr8269415ad.43.1797485573489;
        Wed, 16 Dec 2026 21:32:53 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc4:f16a:a99d:432a:2581:f71b? ([2401:4900:1cc4:f16a:a99d:432a:2581:f71b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53239bcf3sm26983335ad.71.2026.12.16.21.32.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:32:52 -0800 (PST)
Message-ID: <89af6fa6-ff82-4c05-b58a-ece059c6b4a6@redhat.com>
Date: Thu, 17 Dec 2026 11:02:45 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/kexec: don't write before an omitted command line
To: Hardik Garg <hargar@linux.microsoft.com>, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org
Cc: hpa@zytor.com, baoquan.he@linux.dev, rppt@kernel.org,
 pasha.tatashin@soleen.com, pratyush@kernel.org, akpm@linux-foundation.org,
 vgoyal@redhat.com, kexec@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261216193154.43677-1-hargar@linux.microsoft.com>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261216193154.43677-1-hargar@linux.microsoft.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Tujf-p_3IQAr--ezcsjMeqrr5JYnPvxXlDXveIOVgh0_1797485574
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_213259_700737_C88D386B 
X-CRM114-Status: GOOD (  21.85  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/26 1:01 am, Hardik Garg wrote:
> kexec_file_load() accepts a zero cmdline_len, in which case the command
> line buffer is NULL. setup_cmdline() still passes it to memcpy() and
> then terminates the string at cmdline_ptr[cmdline_len - 1], which for a
> normal kexec image is cmdline_ptr[-1]: the last byte of the boot_params
> structure that precedes the command line in the same buffer.
> 
> That byte is padding and the buffer is zeroed, so the result is still an
> empty command line, but the code writes outside the command line and
> calls memcpy() with a NULL source.
> 
> When no command line is supplied or reused, the x86-64 bzImage loader
> in kexec-tools passes a single NUL byte (cmdline_len == 1). By contrast,
> u-root's kexec command passes a length of zero to kexec_file_load().
> 
> Only copy a command line that was supplied, and terminate the result
> only when it is not empty. A crash kernel's command line still has the
> trailing space of its prefix replaced by the terminator.
> 
> Fixes: 27f48d3e633b ("kexec-bzImage64: support for loading bzImage using 64bit entry")
> Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  arch/x86/kernel/kexec-bzimage64.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/x86/kernel/kexec-bzimage64.c b/arch/x86/kernel/kexec-bzimage64.c
> index 3aa77006adab..af5d957cd4e9 100644
> --- a/arch/x86/kernel/kexec-bzimage64.c
> +++ b/arch/x86/kernel/kexec-bzimage64.c
> @@ -86,10 +86,14 @@ static int setup_cmdline(struct kimage *image, struct boot_params *params,
>  			len += sprintf(cmdline_ptr + len,
>  					"dmcryptkeys=0x%lx ", image->dm_crypt_keys_addr);
>  	}
> -	memcpy(cmdline_ptr + len, cmdline, cmdline_len);
> -	cmdline_len += len;
> +	if (cmdline_len) {
> +		memcpy(cmdline_ptr + len, cmdline, cmdline_len);
> +		len += cmdline_len;
> +	}
>  
> -	cmdline_ptr[cmdline_len - 1] = '\0';
> +	/* Terminate the line, replacing the trailing space of a lone prefix. */
> +	if (len)
> +		cmdline_ptr[len - 1] = '\0';
>  
>  	kexec_dprintk("Final command line is: %s\n", cmdline_ptr);
>  	cmdline_ptr_phys = bootparams_load_addr + cmdline_offset;
> 
> base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c

-- 
Regards,
Mukesh Pilaniya


