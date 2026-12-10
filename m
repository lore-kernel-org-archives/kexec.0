Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E02606A334
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nui9Sn9F;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DQaBDiD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=; b=nui9Sn9F5Jft9P
	WdvRb1Bk1Bt3bZpzCtyjVPzqj+HZBgiwE5uWI0dgmLe4gQv2p8tjws8pHhXocPM+0qfoG127NcJny
	U//jhnxbdHMHlWSNunSEphTjetj6s/m/G1snaJ7DAEhJP3sJLBY4SJQcxhcA+mPwd6fIZXW296M5L
	n+t1c9fqVE4brcDnUHYBBqPB32Uv91cAn26Eg4DqJUKJur/INZuS2hCLySASmrZizFz1dOcuvEdfY
	0LsYwddLU95FSEwcZ5qblgfTFpQ1ftdXeUnlQDmjq6i8iuusF0U0mz2g0ZjEReE54HlYUkLKBV/UA
	d3ZPP6FmGiewfQw4a4yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdZ7-0000000F5QB-3g4r;
	Thu, 10 Dec 2026 12:48:05 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdZ3-0000000F5NU-0R9a
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:48:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796906880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
	b=DQaBDiD/8t5n9SbS6z1VtLFR0/8Jf5S1DsoUhGEUf1l6OPJ2urbbshWBqAj8brVDQrpzOE
	0UV64UXZgNkquRtHxyJNW8q7cy/uYWlb3oOOWGZnGuyEpFAMpZGTljMgs3USh3pNSM6JrB
	fuFtDbPq7t75qV8KsF4X5tVzV1eKrOo=
X-MC-Rep: binary re single
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com
 [209.85.161.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-286-KwtJSbVOMjaDcru3g_V61A-1; Thu, 10 Dec 2026 12:47:59 +0000
X-MC-Unique: KwtJSbVOMjaDcru3g_V61A-1
X-Mimecast-MFC-AGG-ID: KwtJSbVOMjaDcru3g_V61A_1796906878
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71acf48ae14so2088815eaf.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 04:47:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906878; x=1797511678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
        b=Emt7Sz4xZzDi4oDAm82LcJS6zUzNA0GSAVGB/UeoZWZGhipj2JFIIMTGqO/H/lvOZb
         vBEHqn/ONE+J98duUUquvhIxu3WcCDjcWtR9jPMM5cBNfpFBuMdzRJPADMi1l7vv6hfh
         8X58PzxXbmasEj3CWqCHNUIGFMpRq5zgLS4m2DyhZOeUczWEmwntV50FrwhfvW8P6p3e
         Cis20JPcafz4qxcd+8HK6xEWwTeqDVLEagGg6OAaKfJMYYG8AK0EHxDgynckPB7Us90v
         Qd858z31iO6D8gVKqHd/uQl0cKDlu3l82mbovrSaryxaBT+XtxWjLZ8uwhE8lh37Muy1
         83OA==
X-Forwarded-Encrypted: i=1; AL+hErGxBzCSY86ZCW4bVkWkjfdtb9rCJGSa/EqwNoLqQPiYjFnT1fW6FonFplDA/Ertm0KtFOEDjQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9lJWQnZnw0f4J0splyKbC0yCo2mbaSFvVi7sseymqhn3LVxuCD
	qaT6o85RKQObHs+WibUAFFSDoBXQglGJ7gef2ZlunZMSCsOe7HT37oRclGFvRwE0gCz0OMxQa0n
	3MlsR28PdJTuG1WyoX2FckfKwimcg28hqcJRkK8OJaeuurnKJyH/lSsLmELwdEQ==
X-Gm-Gg: AZFdTZebYh4JgBQaT6A3DffxESfDJ69sGRXKoXoPaRbqCLGH6MEu3gbVIxYisy8Pzb9
	3r4i0kQOtkfoM1pWKt+L+dCFY61OIAYAvvfw+fGct5sheN/Sh9v/Sb7JTpBKakO1RoLAKL0SqYT
	Y5F4du3EPw4s9buILpyxtprMl1gEVD2hWlvgzKlWdfWwrYHs4xp+4oRGrcBzCeT998z+juyKmFi
	GZu8/jy+cFbwDQlNxBxmZeNXWVMrFVGj7OV6D0i9em7LFZm7Z4do/A/56OS8Jy4zfmj+ZffRPus
	sPfUdlCCPJ/TI8MCI/6nC0DVdGCKKK9T2sm41H5zVWqCI5HtgukcW1/ZSwBjDykpFIdpDirH1kd
	lSZIXv+/ulxHxN4xJHlOKnLJcDYIKyQjcZ3XWB8zDLvc+UBRYQp5+Au1FVTjp78hFPquv5YUBn6
	EOnh6NYbWcTMKZHs5gBQkHP1DKQ1SYKvOpi8uDvTtzZYKX
X-Received: by 2002:a05:6820:221c:b0:71a:e73d:afb7 with SMTP id 006d021491bc7-71c29c133ddmr4817176eaf.73.1796906878166;
        Thu, 10 Dec 2026 04:47:58 -0800 (PST)
X-Received: by 2002:a05:6820:221c:b0:71a:e73d:afb7 with SMTP id 006d021491bc7-71c29c133ddmr4817165eaf.73.1796906877804;
        Thu, 10 Dec 2026 04:47:57 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef? ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4145123fac.11.2026.12.10.04.47.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:47:56 -0800 (PST)
Message-ID: <9e433f46-5a0b-4643-aa90-bf416efa26f5@redhat.com>
Date: Thu, 10 Dec 2026 18:17:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
To: Chris Down <chris@chrisdown.name>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
 <axoOvAk5RNbx4Qly@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axoOvAk5RNbx4Qly@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WS-_CasQj9uwY77X_FsvUn2f0o_NFjyrT0pGj8CMFVw_1796906878
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044801_237795_4CD0C25D 
X-CRM114-Status: GOOD (  12.46  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Chris,
On 10/12/26 8:00 am, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
>> +	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
>> 	isize = get_unaligned_le32(payload + payload_len - 4);
> 
> This is wrong for zstd because the size is only in the frame header:
> 
>     kexec_file(zboot): Implausible decompressed size 3460855772
> 
>> +	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
>> +		return -EINVAL;
>> +	in_len -= ZBOOT_ZSTD_SIZE_LEN;
> 
> For the same reason, this cuts the end off the frame. You can probably use
> zstd_get_frame_header() and fall back to the le32 at payload + payload_len
> for older images.
Thank you for taking the time to review this! I'll get this fixed in v2.

> 
> Thanks,
> 
> Chris

-- 
Regards,
Mukesh Pilaniya


